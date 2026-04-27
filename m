From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vcmi
Date: Mon, 27 Apr 2026 15:02:08 +0000
Message-ID: <514061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514061
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Run `nix build .#vcmi` on master branch.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/327613337

### Relevant log output
```console
FAILED: [code=1] launcher/CMakeFiles/vcmilauncher.dir/vcmilauncher_autogen/mocs_compilation.cpp.o 
/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/g++ -DBOOST_ATOMIC_DYN_LINK -DBOOST_ATOMIC_NO_LIB -DBOOST_CHARCONV_DYN_LINK -DBOOST_CHARCONV_NO_LIB -DBOOST_CHRONO_DYN_LINK -DBOOST_CHRONO_NO_LIB -DBOOST_CONTAINER_DYN_LINK -DBOOST_CONTAINER_NO_LIB -DBOOST_DATE_TIME_DYN_LINK -DBOOST_DATE_TIME_NO_LIB -DBOOST_FILESYSTEM_DYN_LINK -DBOOST_FILESYSTEM_NO_LIB -DBOOST_IOSTREAMS_DYN_LINK -DBOOST_IOSTREAMS_NO_LIB -DBOOST_LOCALE_DYN_LINK -DBOOST_LOCALE_NO_LIB -DBOOST_PROGRAM_OPTIONS_DYN_LINK -DBOOST_PROGRAM_OPTIONS_NO_LIB -DBOOST_RANDOM_DYN_LINK -DBOOST_RANDOM_NO_LIB -DBOOST_REGEX_DYN_LINK -DBOOST_REGEX_NO_LIB -DBOOST_THREAD_DYN_LINK -DBOOST_THREAD_NO_LIB -DENABLE_BATTLE_AI -DENABLE_EDITOR -DENABLE_GOLDMASTER -DENABLE_INNOEXTRACT -DENABLE_LAUNCHER -DENABLE_MMAI -DENABLE_NULLKILLER2_AI -DENABLE_NULLKILLER_AI -DENABLE_QT_TRANSLATIONS -DENABLE_STUPID_AI -DENABLE_TEMPLATE_EDITOR -DM_BIN_DIR=\"/nix/store/6n8npr86bri443c9b0c5z9ala7ljgjws-vcmi-1.7.3/bin\" -DM_DATA_DIR=\"/nix/store/6n8npr86bri443c9b0c5z9ala7ljgjws-vcmi-1.7.3/share/vcmi\" -DM_LIB_DIR=\"/nix/store/6n8npr86bri443c9b0c5z9ala7ljgjws-vcmi-1.7.3/lib/vcmi\" -DQT_CORE_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DSCRIPTING_ENABLED=1 -DVCMI_NO_EXTRA_VERSION -DVCMI_VERSION_MAJOR=1 -DVCMI_VERSION_MINOR=7 -DVCMI_VERSION_PATCH=3 -DVCMI_VERSION_STRING=\"1.7.3\" -I/build/source/build/launcher -I/build/source/launcher -I/build/source/build/launcher/vcmilauncher_autogen/include -I/build/source/lib -I/build/source -I/build/source/include -I/build/source/vcmiqt -I/build/source/launcher/lib/innoextract/src -isystem /nix/store/dn8z9l0z1cl9kj6hyyqv0s3xp2gw2nry-sdl2-compat-2.32.66-dev/include/SDL2 -isystem /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtCore -isystem /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/mkspecs/linux-g++ -isystem /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtWidgets -isystem /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtGui -isystem /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtNetwork -Wall -Wextra -Wpointer-arith -Wuninitialized -Wmismatched-tags -Wno-unused-parameter -Wno-switch -Wno-reorder -Wno-sign-compare -Wno-varargs -O3 -DNDEBUG -std=gnu++20 -fvisibility=hidden -fvisibility-inlines-hidden -fdiagnostics-color=always -fPIC -MD -MT launcher/CMakeFiles/vcmilauncher.dir/vcmilauncher_autogen/mocs_compilation.cpp.o -MF launcher/CMakeFiles/vcmilauncher.dir/vcmilauncher_autogen/mocs_compilation.cpp.o.d -o launcher/CMakeFiles/vcmilauncher.dir/vcmilauncher_autogen/mocs_compilation.cpp.o -c /build/source/build/launcher/vcmilauncher_autogen/mocs_compilation.cpp
In file included from /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtCore/qtdeprecationdefinitions.h:7,
                 from /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtCore/qtconfigmacros.h:12,
                 from /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtCore/qtcoreglobal.h:13,
                 from /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtCore/qglobal.h:24,
                 from /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtCore/QtCore:4,
                 from /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtWidgets/QtWidgetsDepends:3,
                 from /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtWidgets/QtWidgets:3,
                 from /build/source/build/launcher/vcmilauncher_autogen/GEYXX6VQVV/../../../../launcher/aboutProject/../StdInc.h:14,
                 from /build/source/build/launcher/vcmilauncher_autogen/GEYXX6VQVV/../../../../launcher/aboutProject/aboutproject_moc.h:11,
                 from /build/source/build/launcher/vcmilauncher_autogen/GEYXX6VQVV/moc_aboutproject_moc.cpp:9,
                 from /build/source/build/launcher/vcmilauncher_autogen/mocs_compilation.cpp:2:
/build/source/build/launcher/vcmilauncher_autogen/EWIEGA46WW/moc_updatedialog_moc.cpp: In substitution of 'template<class Reference, class const_row_type> struct QRangeModelAdapter< <template-parameter-1-1>, <template-parameter-1-2>, <template-parameter-1-3> >::RowGetter<Reference, const_row_type, typename std::enable_if<is_pointer_v<const_row_type>, void>::type> [with const_row_type = Reference]':
/build/source/build/launcher/vcmilauncher_autogen/EWIEGA46WW/moc_updatedialog_moc.cpp:112:1:   required from here
  112 | QT_WARNING_POP
      | ^~~~~~~~~~~~~~
/build/source/build/launcher/vcmilauncher_autogen/EWIEGA46WW/moc_updatedialog_moc.cpp:112:1: internal compiler error: Segmentation fault
0x24bc4db diagnostic_context::diagnostic_impl(rich_location*, diagnostic_metadata const*, diagnostic_option_id, char const*, __va_list_tag (*) [1], diagnostic_t)
        ???:0
0x24ce2ba internal_error(char const*, ...)
        ???:0
0x107cfb7 crash_signal(int)
        ???:0
0x9c3d6d tsubst(tree_node*, tree_node*, int, tree_node*)
        ???:0
0x9ca441 tsubst_template_args(tree_node*, tree_node*, int, tree_node*)
        ???:0
0x9ca781 tsubst_template_args(tree_node*, tree_node*, int, tree_node*)
        ???:0
0x9c3fbc tsubst(tree_node*, tree_node*, int, tree_node*)
        ???:0
0x9b6c33 get_partial_spec_bindings(tree_node*, tree_node*, tree_node*)
        ???:0
0x9b74da most_specialized_partial_spec(tree_node*, int, bool)
        ???:0
0x936b7c class_decl_loc_t::diag_mismatched_tags(tree_node*)
        ???:0
0x93dbf0 class_decl_loc_t::diag_mismatched_tags()
        ???:0
0x998448 c_parse_file()
        ???:0
0xab3761 c_common_parse_file()
        ???:0
Please submit a full bug report, with preprocessed source (by using -freport-bug).
Please include the complete backtrace with any bug report.
See <https://gcc.gnu.org/bugs/> for instructions.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.12, NixOS, 26.05 (Yarara), 26.05.20260416.b86751b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/i2gsp87gqp16whm9mw0ybk9n84zir01x-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514061
