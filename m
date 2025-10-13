From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ghc_filesystem
Date: Mon, 13 Oct 2025 07:06:30 +0000
Message-ID: <451580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451580
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix build github:NixOS/nixpkgs#ghc_filesystem` (or equivalent)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixpkgs/trunk/ghc_filesystem.aarch64-darwin

### Relevant log output
```console
Running phase: unpackPhase
unpacking source archive /nix/store/syhycshifbn8c6l3qq7ddm4fvl0j10zx-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/mch9ildghylpf8kwpp34y513ak2jhgfd-filesystem-1.5.14/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/mch9ildghylpf8kwpp34y513ak2jhgfd-filesystem-1.5.14/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/mch9ildghylpf8kwpp34y513ak2jhgfd-filesystem-1.5.14/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/mch9ildghylpf8kwpp34y513ak2jhgfd-filesystem-1.5.14/share/doc/filesystem -DCMAKE_INSTALL_INFODIR=/nix/store/mch9ildghylpf8kwpp34y513ak2jhgfd-filesystem-1.5.14/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/mch9ildghylpf8kwpp34y513ak2jhgfd-filesystem-1.5.14/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/mch9ildghylpf8kwpp34y513ak2jhgfd-filesystem-1.5.14/include -DCMAKE_INSTALL_SBINDIR=/nix/store/mch9ildghylpf8kwpp34y513ak2jhgfd-filesystem-1.5.14/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/mch9ildghylpf8kwpp34y513ak2jhgfd-filesystem-1.5.14/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/mch9ildghylpf8kwpp34y513ak2jhgfd-filesystem-1.5.14/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/l58v977vq4qy58m1bw60bzrpkywizz2b-clang-wrapper-21.1.1/bin/strip -DCMAKE_RANLIB=/nix/store/l58v977vq4qy58m1bw60bzrpkywizz2b-clang-wrapper-21.1.1/bin/ranlib -DCMAKE_AR=/nix/store/l58v977vq4qy58m1bw60bzrpkywizz2b-clang-wrapper-21.1.1/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/mch9ildghylpf8kwpp34y513ak2jhgfd-filesystem-1.5.14
CMake Deprecation Warning at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.


-- The C compiler identification is Clang 21.1.1
-- The CXX compiler identification is Clang 21.1.1
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/l58v977vq4qy58m1bw60bzrpkywizz2b-clang-wrapper-21.1.1/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/l58v977vq4qy58m1bw60bzrpkywizz2b-clang-wrapper-21.1.1/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- System name: Darwin
-- Compiler ID: Clang
-- CMAKE_CXX_COMPILE_FEATURES: cxx_std_98;cxx_template_template_parameters;cxx_std_11;cxx_alias_templates;cxx_alignas;cxx_alignof;cxx_attributes;cxx_auto_type;cxx_constexpr;cxx_decltype;cxx_decltype_incomplete_return_types;cxx_default_function_template_args;cxx_defaulted_functions;cxx_defaulted_move_initializers;cxx_delegating_constructors;cxx_deleted_functions;cxx_enum_forward_declarations;cxx_explicit_conversions;cxx_extended_friend_declarations;cxx_extern_templates;cxx_final;cxx_func_identifier;cxx_generalized_initializers;cxx_inheriting_constructors;cxx_inline_namespaces;cxx_lambdas;cxx_local_type_template_args;cxx_long_long_type;cxx_noexcept;cxx_nonstatic_member_init;cxx_nullptr;cxx_override;cxx_range_for;cxx_raw_string_literals;cxx_reference_qualified_functions;cxx_right_angle_brackets;cxx_rvalue_references;cxx_sizeof_member;cxx_static_assert;cxx_strong_enums;cxx_thread_local;cxx_trailing_return_types;cxx_unicode_literals;cxx_uniform_initialization;cxx_unrestricted_unions;cxx_user_literals;cxx_variadic_macros;cxx_variadic_templates;cxx_std_14;cxx_aggregate_default_initializers;cxx_attribute_deprecated;cxx_binary_literals;cxx_contextual_conversions;cxx_decltype_auto;cxx_digit_separators;cxx_generic_lambdas;cxx_lambda_init_captures;cxx_relaxed_constexpr;cxx_return_type_deduction;cxx_variable_templates;cxx_std_17;cxx_std_20;cxx_std_23;cxx_std_26
Generating test runner for normal test...
-- Configuring done (1.3s)
-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_FIND_USE_PACKAGE_REGISTRY
    CMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /private/tmp/nix-build-filesystem-1.5.14.drv-0/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
build flags: -j2 SHELL=/nix/store/xhsnsmvh1ka5mxszd1psxq36vaanb8jy-bash-5.3p3/bin/bash
[  8%] Building CXX object test/CMakeFiles/std_filesystem_test.dir/filesystem_test.cpp.o
[  8%] Building CXX object test/CMakeFiles/filesystem_test.dir/filesystem_test.cpp.o
In file included from /private/tmp/nix-build-filesystem-1.5.14.drv-0/source/test/filesystem_test.cpp:62:
/private/tmp/nix-build-filesystem-1.5.14.drv-0/source/include/ghc/filesystem.hpp:1675:22: error: implicit conversion from 'const char16_t' to 'char32_t' may change the meaning of the represented code unit [-Werror,-Wcharacter-conversion]
 1675 |         char32_t c = *iter;
      |                  ~   ^~~~~
/private/tmp/nix-build-filesystem-1.5.14.drv-0/source/test/filesystem_test.cpp:356:79: note: in instantiation of function template specialization 'ghc::filesystem::detail::toUtf8<std::u16string, 2>' requested here
  356 |     CHECK(std::string("\xc3\xa4/\xe2\x82\xac\xf0\x9d\x84\x9e") == fs::detail::toUtf8(std::u16string(u"\u00E4/\u20AC\U0001D11E")));
      |                                                                               ^
/private/tmp/nix-build-filesystem-1.5.14.drv-0/source/test/catch.hpp:17670:97: note: expanded from macro 'CHECK'
 17670 | #define CHECK( ... ) INTERNAL_CATCH_TEST( "CHECK", Catch::ResultDisposition::ContinueOnFailure, __VA_ARGS__ )
       |                                                                                                 ^
/private/tmp/nix-build-filesystem-1.5.14.drv-0/source/test/catch.hpp:2703:40: note: expanded from macro 'INTERNAL_CATCH_TEST'
 2703 |         CATCH_INTERNAL_IGNORE_BUT_WARN(__VA_ARGS__); \
      |                                        ^
/private/tmp/nix-build-filesystem-1.5.14.drv-0/source/test/catch.hpp:165:76: note: expanded from macro 'CATCH_INTERNAL_IGNORE_BUT_WARN'
  165 | #    define CATCH_INTERNAL_IGNORE_BUT_WARN(...) (void)__builtin_constant_p(__VA_ARGS__) /* NOLINT(cppcoreguidelines-pro-type-vararg, hicpp-vararg) */
      |                                                                            ^
1 error generated.
make[2]: *** [test/CMakeFiles/filesystem_test.dir/build.make:79: test/CMakeFiles/filesystem_test.dir/filesystem_test.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:156: test/CMakeFiles/filesystem_test.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 12%] Linking CXX executable std_filesystem_test
[ 12%] Built target std_filesystem_test
make: *** [Makefile:146: all] Error 2
```
### Additional context

* Only happens on Darwin
* Still happens on latest master
* Breaks `prismlauncher` and possibly other downstream packages
* The latest tagged version of the package is 2.5 years old. I tried bumping to the latest commit and that did not solve the problem

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/rha6l001y2yr1ldjxcq2msq3fmd4kpwz-source`

### Notify maintainers

@bbjubjub2494 @getchoo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/451580
