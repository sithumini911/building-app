import 'package:flutter/material.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _nicController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _officePhoneController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _petNameController = TextEditingController();
  final TextEditingController _nicknameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  String? _selectedUserType;
  String? _selectedOffice;

  final List<String> _userTypes = [
    'Select Your Roll',
    'Principal',
    'Technical Officer',
    'District Eng.',
    'Chief Eng.'
  ];

  final List<String> _offices = [
    'select your office',
    'Head Office',
    'Regional Office',
    'District Office',
    'Field Office'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                
                // Title
                const Center(
                  child: Text(
                    'Signup (TO)',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ),
                
                const SizedBox(height: 30),

                // User Type Dropdown
                _buildDropdown(
                  label: 'User Type:',
                  value: _selectedUserType,
                  items: _userTypes,
                  onChanged: (value) {
                    setState(() {
                      _selectedUserType = value;
                    });
                  },
                  validator: (value) {
                    if (value == null || value == 'Select Your Roll') {
                      return 'Please select your role';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // Technical Officer Name
                _buildTextField(
                  label: 'Technical Officer Name:',
                  hint: 'Enter Your Name',
                  controller: _nameController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your name';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // NIC Number
                _buildTextField(
                  label: 'NIC Number:',
                  hint: 'Enter Your NIC',
                  controller: _nicController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your NIC number';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // Select Office Dropdown
                _buildDropdown(
                  label: 'Select Your Office:',
                  value: _selectedOffice,
                  items: _offices,
                  onChanged: (value) {
                    setState(() {
                      _selectedOffice = value;
                    });
                  },
                  validator: (value) {
                    if (value == null || value == 'select your office') {
                      return 'Please select your office';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // Email
                _buildTextField(
                  label: 'Email:',
                  hint: 'Enter Your Email Address',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    }
                    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                      return 'Please enter a valid email';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // Office Phone Number
                _buildTextField(
                  label: 'Office Phone Number:',
                  hint: 'Enter Your Office Phone Number',
                  controller: _officePhoneController,
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter office phone number';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // Mobile Number
                _buildTextField(
                  label: 'Mobile Number:',
                  hint: 'Enter Your Mobile Number',
                  controller: _mobileController,
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter mobile number';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // First Pet Name
                _buildTextField(
                  label: 'First Pet Name:',
                  hint: 'Enter Your First Pet Name',
                  controller: _petNameController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your first pet name';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // Childhood nickname
                _buildTextField(
                  label: 'Childhood nickname:',
                  hint: 'Enter Your Childhood nickname',
                  controller: _nicknameController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your childhood nickname';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // Password
                _buildTextField(
                  label: 'Enter Your Password:',
                  hint: 'Enter Your Password',
                  controller: _passwordController,
                  obscureText: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter password';
                    }
                    if (value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // Confirm Password
                _buildTextField(
                  label: 'Enter Password Again:',
                  hint: 'Re-Enter Your Password',
                  controller: _confirmPasswordController,
                  obscureText: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please confirm your password';
                    }
                    if (value != _passwordController.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 30),

                // Divider
                const Divider(
                  thickness: 1,
                  color: Colors.grey,
                ),

                const SizedBox(height: 20),

                // Sign Up Button
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _submitForm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Sign Up',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Sign in link
                Center(
                  child: GestureDetector(
                    onTap: () {
                      // Navigate to sign in page
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Navigate to Sign In page'),
                        ),
                      );
                    },
                    child: const Text(
                      'Already Registered ? Sign in',
                      style: TextStyle(
                        color: Colors.blue,
                        fontSize: 16,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String label,
    required String? value,
    required List<String> items,
    required Function(String?) onChanged,
    required String? Function(String?) validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: value,
          items: items.map((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(
                item,
                style: TextStyle(
                  color: item == 'Select Your Roll' || item == 'select your office'
                      ? Colors.grey
                      : Colors.black,
                ),
              ),
            );
          }).toList(),
          onChanged: onChanged,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
          validator: validator,
        ),
      ],
    );
  }

  Widget _buildTextField({
    required String label,
    required String hint,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    bool obscureText = false,
    required String? Function(String?) validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: obscureText,
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
          validator: validator,
        ),
      ],
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      // Form is valid, process the data
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Signup successful for ${_nameController.text}'),
          backgroundColor: Colors.green,
        ),
      );
      
      // Here you would typically send data to your backend
      print('User Type: $_selectedUserType');
      print('Name: ${_nameController.text}');
      print('NIC: ${_nicController.text}');
      print('Office: $_selectedOffice');
      print('Email: ${_emailController.text}');
      print('Office Phone: ${_officePhoneController.text}');
      print('Mobile: ${_mobileController.text}');
      print('Pet Name: ${_petNameController.text}');
      print('Nickname: ${_nicknameController.text}');
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _nicController.dispose();
    _emailController.dispose();
    _officePhoneController.dispose();
    _mobileController.dispose();
    _petNameController.dispose();
    _nicknameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }
}