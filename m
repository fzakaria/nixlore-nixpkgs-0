From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: evolution-ews
Date: Fri, 14 Nov 2025 16:05:00 +0000
Message-ID: <461607.c3533464082@nixpkgs.nixlore.dev>
In-Reply-To: <461607@nixpkgs.nixlore.dev>
References: <461607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461607#issuecomment-3533464082
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3.58.1 builds fine, so seems this was fixed upstream.

build log
```
warning: Git tree '/home/tlv/dev/nixpkgs' is dirty
checking outputs of '/nix/store/395djg8c1vp79vjlrnrlvdvbmn1lbxnz-evolution-ews-3.58.1.drv'...
evolution-ews> Running phase: unpackPhase
evolution-ews> unpacking source archive /nix/store/klw0m6ypyd45mrnmw0svi9pysp03yk0z-evolution-ews-3.58.1.tar.xz
evolution-ews> source root is evolution-ews-3.58.1
evolution-ews> setting SOURCE_DATE_EPOCH to timestamp 1760080879 of file "evolution-ews-3.58.1/tests/traces/Exchange2010_SP2/camel/folder/move_valid_folder_to_invalid_folder"
evolution-ews> Running phase: patchPhase
evolution-ews> applying patch /nix/store/n774a3k1jx217g3l2wpm0wicr11vasj0-hardcode-gsettings.patch
evolution-ews> patching file src/EWS/camel/camel-ews-utils.c
evolution-ews> Hunk #1 succeeded at 1562 (offset 12 lines).
evolution-ews> Hunk #2 succeeded at 1570 (offset 12 lines).
evolution-ews> patching file src/Microsoft365/camel/camel-m365-store.c
evolution-ews> Hunk #1 succeeded at 311 (offset 6 lines).
evolution-ews> Hunk #2 succeeded at 319 (offset 6 lines).
evolution-ews> patching file src/Microsoft365/common/e-m365-tz-utils.c
evolution-ews> patching file src/common/e-ews-common-utils.c
evolution-ews> Running phase: updateAutotoolsGnuConfigScriptsPhase
evolution-ews> Running phase: configurePhase
evolution-ews> cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/doc/evolution-ews -DCMAKE_INSTALL_INFODIR=/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib -DCMAKE_STRIP=/nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1 -DFORCE_INSTALL_PREFIX=ON
evolution-ews> -- The C compiler identification is GNU 14.3.0
evolution-ews> -- Detecting C compiler ABI info
evolution-ews> -- Detecting C compiler ABI info - done
evolution-ews> -- Check for working C compiler: /nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/gcc - skipped
evolution-ews> -- Detecting C compile features
evolution-ews> -- Detecting C compile features - done
evolution-ews> -- Found Gettext: /nix/store/h9alj6a9rbxs0igfs5lmvsg2hb0vam24-gettext-0.25.1/bin/msgmerge (found version "0.25.1")
evolution-ews> -- Found PkgConfig: /nix/store/jdphp8w273n02mxi9gdpdyy0qqsha70r-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
evolution-ews> -- Performing Test c_flag_-Wformat_supported
evolution-ews> -- Performing Test c_flag_-Wformat_supported - Success
evolution-ews> -- Performing Test c_flag_-Wformat-security_supported
evolution-ews> -- Performing Test c_flag_-Wformat-security_supported - Success
evolution-ews> -- Performing Test c_flag_-Winit-self_supported
evolution-ews> -- Performing Test c_flag_-Winit-self_supported - Success
evolution-ews> -- Performing Test c_flag_-Wmissing-declarations_supported
evolution-ews> -- Performing Test c_flag_-Wmissing-declarations_supported - Success
evolution-ews> -- Performing Test c_flag_-Wmissing-noreturn_supported
evolution-ews> -- Performing Test c_flag_-Wmissing-noreturn_supported - Success
evolution-ews> -- Performing Test c_flag_-Wpointer-arith_supported
evolution-ews> -- Performing Test c_flag_-Wpointer-arith_supported - Success
evolution-ews> -- Performing Test c_flag_-Wredundant-decls_supported
evolution-ews> -- Performing Test c_flag_-Wredundant-decls_supported - Success
evolution-ews> -- Performing Test c_flag_-Wshadow_supported
evolution-ews> -- Performing Test c_flag_-Wshadow_supported - Success
evolution-ews> -- Performing Test c_flag_-Wundef_supported
evolution-ews> -- Performing Test c_flag_-Wundef_supported - Success
evolution-ews> -- Performing Test c_flag_-Wwrite-strings_supported
evolution-ews> -- Performing Test c_flag_-Wwrite-strings_supported - Success
evolution-ews> -- Performing Test c_flag_-Wno-cast-function-type_supported
evolution-ews> -- Performing Test c_flag_-Wno-cast-function-type_supported - Success
evolution-ews> -- Performing Test c_flag_-fno-strict-aliasing_supported
evolution-ews> -- Performing Test c_flag_-fno-strict-aliasing_supported - Success
evolution-ews> -- Performing Test c_flag_-Wno-deprecated-declarations_supported
evolution-ews> -- Performing Test c_flag_-Wno-deprecated-declarations_supported - Success
evolution-ews> -- Performing Test c_flag_-Wno-missing-include-dirs_supported
evolution-ews> -- Performing Test c_flag_-Wno-missing-include-dirs_supported - Success
evolution-ews> -- Performing Test c_flag_-Werror-implicit-function-declaration_supported
evolution-ews> -- Performing Test c_flag_-Werror-implicit-function-declaration_supported - Success
evolution-ews> -- Performing Test c_flag_-Wdeclaration-after-statement_supported
evolution-ews> -- Performing Test c_flag_-Wdeclaration-after-statement_supported - Success
evolution-ews> -- Performing Test c_flag_-Wno-missing-field-initializers_supported
evolution-ews> -- Performing Test c_flag_-Wno-missing-field-initializers_supported - Success
evolution-ews> -- Performing Test c_flag_-Wno-sign-compare_supported
evolution-ews> -- Performing Test c_flag_-Wno-sign-compare_supported - Success
evolution-ews> -- Performing Test c_flag_-Wno-unused-parameter_supported
evolution-ews> -- Performing Test c_flag_-Wno-unused-parameter_supported - Success
evolution-ews> -- Performing Test c_flag_-Wnested-externs_supported
evolution-ews> -- Performing Test c_flag_-Wnested-externs_supported - Success
evolution-ews> -- Checking for module 'camel-1.2>=3.58.1'
evolution-ews> --   Found camel-1.2, version 3.58.1
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> -- Checking for module 'evolution-data-server-1.2>=3.58.1'
evolution-ews> --   Found evolution-data-server-1.2, version 3.58.1
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> -- Checking for module 'libebackend-1.2>=3.58.1'
evolution-ews> --   Found libebackend-1.2, version 3.58.1
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> -- Checking for module 'libebook-1.2>=3.58.1'
evolution-ews> --   Found libebook-1.2, version 3.58.1
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> -- Checking for module 'libecal-2.0>=3.58.1'
evolution-ews> --   Found libecal-2.0, version 3.58.1
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> -- Checking for module 'libedata-book-1.2>=3.58.1'
evolution-ews> --   Found libedata-book-1.2, version 3.58.1
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> -- Checking for module 'libedata-cal-2.0>=3.58.1'
evolution-ews> --   Found libedata-cal-2.0, version 3.58.1
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> -- Checking for module 'libedataserver-1.2>=3.58.1'
evolution-ews> --   Found libedataserver-1.2, version 3.58.1
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> -- Checking for module 'evolution-shell-3.0>=3.58.1'
evolution-ews> --   Found evolution-shell-3.0, version 3.58.1
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> -- Checking for module 'evolution-mail-3.0>=3.58.1'
evolution-ews> --   Found evolution-mail-3.0, version 3.58.1
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> -- Checking for module 'evolution-calendar-3.0>=3.58.1'
evolution-ews> --   Found evolution-calendar-3.0, version 3.58.1
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> -- Checking for modules 'glib-2.0>=2.68;gtk+-3.0>=3.10'
evolution-ews> --   Found glib-2.0, version 2.86.1
evolution-ews> --   Found gtk+-3.0, version 3.24.51
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> -- Checking for module 'libsoup-3.0>=3.0'
evolution-ews> --   Found libsoup-3.0, version 3.6.5
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> -- Checking for module 'libical-glib>=3.0.5'
evolution-ews> --   Found libical-glib, version 3.0.20
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> -- Checking for module 'json-glib-1.0>=1.0.4'
evolution-ews> --   Found json-glib-1.0, version 1.10.8
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> Package sysprof-capture-4 was not found in the pkg-config search path.
evolution-ews> Perhaps you should add the directory containing `sysprof-capture-4.pc'
evolution-ews> to the PKG_CONFIG_PATH environment variable
evolution-ews> Package 'sysprof-capture-4', required by 'glib-2.0', not found
evolution-ews> -- Checking for module 'libmspack>=0.4'
evolution-ews> --   Found libmspack, version 0.11alpha
evolution-ews> -- Performing Test HAVE_SOUP_MESSAGE_IDEMPOTENT_FLAG
evolution-ews> -- Performing Test HAVE_SOUP_MESSAGE_IDEMPOTENT_FLAG - Success
evolution-ews> -- Performing Test HAVE_I_CAL_RECURRENCE_GET_BY
evolution-ews> -- Performing Test HAVE_I_CAL_RECURRENCE_GET_BY - Failed
evolution-ews> -- Configure options:
evolution-ews> --    LIB_SUFFIX ........................
evolution-ews> --    CMAKE_INSTALL_PREFIX .............. /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1
evolution-ews> --    BIN_INSTALL_DIR ................... /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/bin
evolution-ews> --    INCLUDE_INSTALL_DIR ............... /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/include
evolution-ews> --    LIB_INSTALL_DIR ................... /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib
evolution-ews> --    LIBEXEC_INSTALL_DIR ............... /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/libexec
evolution-ews> --    SHARE_INSTALL_PREFIX .............. /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share
evolution-ews> --    LOCALE_INSTALL_DIR ................ /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale
evolution-ews> --    SYSCONF_INSTALL_DIR ............... /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/etc
evolution-ews> --    ENABLE_CODE_COVERAGE .............. OFF
evolution-ews> --    ENABLE_SCHEMAS_COMPILE ............ ON
evolution-ews> --    ENABLE_MAINTAINER_MODE ............ OFF
evolution-ews> --    WITH_MSPACK ....................... ON
evolution-ews> --    ENABLE_TESTS ...................... OFF
evolution-ews> --    WITH_OFFICE365_TENANT ............. common
evolution-ews> --    WITH_OFFICE365_CLIENT_ID .......... 20460e5d-ce91-49af-a3a5-70b6be7486d1
evolution-ews> --    WITH_OFFICE365_REDIRECT_URI ....... https://login.microsoftonline.com/common/oauth2/nativeclient
evolution-ews> --    WITH_OFFICE365_ENDPOINT_HOST ...... login.microsoftonline.com
evolution-ews> --    WITH_MICROSOFT365_TENANT .......... common
evolution-ews> --    WITH_MICROSOFT365_CLIENT_ID ....... 20460e5d-ce91-49af-a3a5-70b6be7486d1
evolution-ews> --    WITH_MICROSOFT365_REDIRECT_URI .... https://login.microsoftonline.com/common/oauth2/nativeclient
evolution-ews> --    WITH_MICROSOFT365_ENDPOINT_HOST ... login.microsoftonline.com
evolution-ews> --    FORCE_INSTALL_PREFIX .............. ON
evolution-ews> -- Configuring done (3.1s)
evolution-ews> -- Generating done (0.0s)
evolution-ews> CMake Warning:
evolution-ews>   Manually-specified variables were not used by the project:
evolution-ews> 
evolution-ews>     CMAKE_CXX_COMPILER
evolution-ews>     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
evolution-ews>     CMAKE_INSTALL_BINDIR
evolution-ews>     CMAKE_INSTALL_DOCDIR
evolution-ews>     CMAKE_INSTALL_INCLUDEDIR
evolution-ews>     CMAKE_INSTALL_INFODIR
evolution-ews>     CMAKE_INSTALL_LIBDIR
evolution-ews>     CMAKE_INSTALL_LIBEXECDIR
evolution-ews>     CMAKE_INSTALL_LOCALEDIR
evolution-ews>     CMAKE_INSTALL_MANDIR
evolution-ews>     CMAKE_INSTALL_SBINDIR
evolution-ews> 
evolution-ews> 
evolution-ews> -- Build files have been written to: /build/evolution-ews-3.58.1/build
evolution-ews> cmake: enabled parallel building
evolution-ews> cmake: enabled parallel installing
evolution-ews> Running phase: buildPhase
evolution-ews> build flags: -j12 SHELL=/nix/store/qsydfxm1vq6q9jac2kq3r8kn0xdmsldf-bash-5.3p3/bin/bash
evolution-ews> [  0%] Building C object src/common/CMakeFiles/evolution-ews-common.dir/e-ews-common-utils.c.o
evolution-ews> [  2%] Building C object src/common/CMakeFiles/evolution-ews-common.dir/e-ms-oapxbc-util.c.o
evolution-ews> [  2%] Generating module-ews-configuration.error
evolution-ews> [  2%] Building C object src/EWS/addressbook/CMakeFiles/oab-decode-test.dir/oab-decode-test.c.o
evolution-ews> [  3%] Generating ca.gmo
evolution-ews> [  3%] Generating bs.gmo
evolution-ews> [  4%] Generating cs.gmo
evolution-ews> [  5%] Building C object src/EWS/addressbook/CMakeFiles/oab-decode-test.dir/ews-oab-decoder.c.o
evolution-ews> [  5%] Generating as.gmo
evolution-ews> [  6%] Generating bn_IN.gmo
evolution-ews> [  7%] Generating po/.intltool-merge-cache
evolution-ews> [  7%] Building C object src/EWS/addressbook/CMakeFiles/gal-lzx-decompress-test.dir/ews-oab-decompress.c.o
evolution-ews> [  8%] Generating de.gmo
evolution-ews> [  8%] Generating el.gmo
evolution-ews> [  8%] Generating da.gmo
evolution-ews> [  8%] Building C object src/EWS/addressbook/CMakeFiles/gal-lzx-decompress-test.dir/gal-lzx-decompress-test.c.o
evolution-ews> [  8%] Generating es.gmo
evolution-ews> [  9%] Generating en_GB.gmo
evolution-ews> [ 10%] Generating eu.gmo
evolution-ews> [ 11%] Generating gl.gmo
evolution-ews> [ 11%] Generating fr.gmo
evolution-ews> [ 11%] Generating fa.gmo
evolution-ews> [ 12%] Generating gu.gmo
evolution-ews> [ 12%] Generating hi.gmo
evolution-ews> [ 12%] Built target configuration-error-files
evolution-ews> [ 13%] Generating hr.gmo
evolution-ews> [ 14%] Generating it.gmo
evolution-ews> [ 14%] Generating ja.gmo
evolution-ews> [ 15%] Generating id.gmo
evolution-ews> [ 15%] Generating hu.gmo
evolution-ews> [ 15%] Generating kn.gmo
evolution-ews> [ 16%] Generating ka.gmo
evolution-ews> [ 17%] Generating lt.gmo
evolution-ews> [ 17%] Generating lv.gmo
evolution-ews> [ 18%] Generating mr.gmo
evolution-ews> [ 18%] Generating nb.gmo
evolution-ews> [ 18%] Generating oc.gmo
evolution-ews> [ 19%] Generating nl.gmo
evolution-ews> [ 19%] Generating pl.gmo
evolution-ews> [ 20%] Generating or.gmo
evolution-ews> [ 21%] Generating pt.gmo
evolution-ews> [ 21%] Generating pt_BR.gmo
evolution-ews> [ 22%] Generating ro.gmo
evolution-ews> [ 22%] Generating ru.gmo
evolution-ews> [ 23%] Generating sk.gmo
evolution-ews> [ 24%] Generating sl.gmo
evolution-ews> [ 24%] Generating sr.gmo
evolution-ews> [ 25%] Generating sv.gmo
evolution-ews> [ 25%] Generating sr@latin.gmo
evolution-ews> [ 26%] Generating ta.gmo
evolution-ews> [ 26%] Generating te.gmo
evolution-ews> [ 27%] Generating tr.gmo
evolution-ews> [ 28%] Generating zh_CN.gmo
evolution-ews> [ 28%] Generating uk.gmo
evolution-ews> [ 28%] Built target gmo-files
evolution-ews> [ 29%] Linking C executable gal-lzx-decompress-test
evolution-ews> [ 29%] Built target gal-lzx-decompress-test
evolution-ews> [ 29%] Built target intltool-merge-cache
evolution-ews> [ 29%] Built target appdata-org.gnome.Evolution-ews.metainfo.xml
evolution-ews> [ 29%] Built target appdata-files
evolution-ews> [ 29%] Linking C shared library libevolution-ews-common.so
evolution-ews> [ 29%] Built target evolution-ews-common
evolution-ews> [ 30%] Generating e-m365-enumtypes.h
evolution-ews> [ 30%] Generating e-m365-enumtypes.c
evolution-ews> [ 31%] Generating e-ews-enumtypes.h
evolution-ews> [ 31%] Generating e-ews-enumtypes.c
evolution-ews> [ 32%] Building C object src/Microsoft365/common/CMakeFiles/evolution-microsoft365.dir/camel-m365-settings.c.o
evolution-ews> [ 32%] Building C object src/Microsoft365/common/CMakeFiles/evolution-microsoft365.dir/e-m365-json-utils.c.o
evolution-ews> [ 33%] Building C object src/Microsoft365/common/CMakeFiles/evolution-microsoft365.dir/e-m365-enumtypes.c.o
evolution-ews> [ 34%] Building C object src/Microsoft365/common/CMakeFiles/evolution-microsoft365.dir/camel-sasl-xoauth2-microsoft365.c.o
evolution-ews> [ 34%] Building C object src/Microsoft365/common/CMakeFiles/evolution-microsoft365.dir/e-source-m365-folder.c.o
evolution-ews> [ 35%] Building C object src/Microsoft365/common/CMakeFiles/evolution-microsoft365.dir/e-m365-tz-utils.c.o
evolution-ews> [ 36%] Building C object src/Microsoft365/common/CMakeFiles/evolution-microsoft365.dir/e-m365-connection.c.o
evolution-ews> [ 36%] Building C object src/Microsoft365/common/CMakeFiles/evolution-microsoft365.dir/e-oauth2-service-microsoft365.c.o
evolution-ews> [ 37%] Building C object src/EWS/common/CMakeFiles/evolution-ews.dir/camel-ews-settings.c.o
evolution-ews> [ 37%] Building C object src/EWS/common/CMakeFiles/evolution-ews.dir/e-ews-calendar-utils.c.o
evolution-ews> [ 37%] Building C object src/EWS/common/CMakeFiles/evolution-ews.dir/camel-sasl-xoauth2-office365.c.o
evolution-ews> [ 38%] Linking C executable oab-decode-test
evolution-ews> [ 39%] Building C object src/EWS/common/CMakeFiles/evolution-ews.dir/e-ews-camel-common.c.o
evolution-ews> [ 39%] Building C object src/EWS/common/CMakeFiles/evolution-ews.dir/e-ews-connection.c.o
evolution-ews> [ 40%] Building C object src/EWS/common/CMakeFiles/evolution-ews.dir/e-ews-connection-utils.c.o
evolution-ews> [ 40%] Built target oab-decode-test
evolution-ews> [ 40%] Building C object src/EWS/common/CMakeFiles/evolution-ews.dir/e-ews-debug.c.o
evolution-ews> [ 41%] Building C object src/EWS/common/CMakeFiles/evolution-ews.dir/e-ews-item.c.o
evolution-ews> [ 41%] Building C object src/EWS/common/CMakeFiles/evolution-ews.dir/e-ews-folder.c.o
evolution-ews> [ 42%] Building C object src/EWS/common/CMakeFiles/evolution-ews.dir/e-ews-notification.c.o
evolution-ews> [ 43%] Building C object src/EWS/common/CMakeFiles/evolution-ews.dir/e-ews-item-change.c.o
evolution-ews> [ 43%] Building C object src/EWS/common/CMakeFiles/evolution-ews.dir/e-ews-oof-settings.c.o
evolution-ews> [ 44%] Building C object src/EWS/common/CMakeFiles/evolution-ews.dir/e-ews-query-to-restriction.c.o
evolution-ews> [ 44%] Building C object src/EWS/common/CMakeFiles/evolution-ews.dir/e-ews-request.c.o
evolution-ews> [ 45%] Building C object src/EWS/common/CMakeFiles/evolution-ews.dir/e-oauth2-service-office365.c.o
evolution-ews> [ 45%] Building C object src/EWS/common/CMakeFiles/evolution-ews.dir/e-soap-request.c.o
evolution-ews> [ 46%] Building C object src/EWS/common/CMakeFiles/evolution-ews.dir/e-soap-response.c.o
evolution-ews> [ 46%] Building C object src/EWS/common/CMakeFiles/evolution-ews.dir/e-source-ews-folder.c.o
evolution-ews> [ 47%] Building C object src/EWS/common/CMakeFiles/evolution-ews.dir/ews-errors.c.o
evolution-ews> [ 47%] Building C object src/EWS/common/CMakeFiles/evolution-ews.dir/e-ews-enumtypes.c.o
evolution-ews> [ 47%] Linking C shared library libevolution-microsoft365.so
evolution-ews> [ 47%] Built target evolution-microsoft365
evolution-ews> [ 52%] Building C object src/Microsoft365/registry/CMakeFiles/module-microsoft365-backend.dir/e-m365-backend-factory.c.o
evolution-ews> [ 51%] Building C object src/Microsoft365/calendar/CMakeFiles/ecalbackendmicrosoft365.dir/e-cal-backend-m365-utils.c.o
evolution-ews> [ 51%] Building C object src/Microsoft365/registry/CMakeFiles/module-microsoft365-backend.dir/e-m365-backend.c.o
evolution-ews> [ 52%] Building C object src/Microsoft365/calendar/CMakeFiles/ecalbackendmicrosoft365.dir/e-cal-backend-m365-recur-blob.c.o
evolution-ews> [ 51%] Building C object src/Microsoft365/registry/CMakeFiles/module-microsoft365-backend.dir/e-source-m365-deltas.c.o
evolution-ews> [ 52%] Building C object src/Microsoft365/calendar/CMakeFiles/ecalbackendmicrosoft365.dir/e-cal-backend-m365.c.o
evolution-ews> [ 52%] Building C object src/Microsoft365/addressbook/CMakeFiles/ebookbackendmicrosoft365.dir/e-book-backend-m365-factory.c.o
evolution-ews> [ 52%] Building C object src/Microsoft365/registry/CMakeFiles/module-microsoft365-backend.dir/module-m365-backend.c.o
evolution-ews> [ 51%] Building C object src/Microsoft365/camel/CMakeFiles/camelmicrosoft365-priv.dir/camel-m365-folder.c.o
evolution-ews> [ 53%] Building C object src/Microsoft365/calendar/CMakeFiles/ecalbackendmicrosoft365.dir/e-cal-backend-m365-factory.c.o
evolution-ews> [ 53%] Building C object src/Microsoft365/addressbook/CMakeFiles/ebookbackendmicrosoft365.dir/e-book-backend-m365.c.o
evolution-ews> [ 54%] Linking C shared library libevolution-ews.so
evolution-ews> [ 55%] Building C object src/Microsoft365/camel/CMakeFiles/camelmicrosoft365-priv.dir/camel-m365-folder-summary.c.o
evolution-ews> [ 56%] Building C object src/Microsoft365/camel/CMakeFiles/camelmicrosoft365-priv.dir/camel-m365-message-info.c.o
evolution-ews> [ 56%] Building C object src/Microsoft365/camel/CMakeFiles/camelmicrosoft365-priv.dir/camel-m365-store.c.o
evolution-ews> [ 57%] Building C object src/Microsoft365/camel/CMakeFiles/camelmicrosoft365-priv.dir/camel-m365-store-summary.c.o
evolution-ews> [ 57%] Building C object src/Microsoft365/camel/CMakeFiles/camelmicrosoft365-priv.dir/camel-m365-transport.c.o
evolution-ews> [ 57%] Built target evolution-ews
evolution-ews> [ 58%] Building C object src/Microsoft365/camel/CMakeFiles/camelmicrosoft365-priv.dir/camel-m365-utils.c.o
evolution-ews> [ 59%] Linking C shared module module-microsoft365-backend.so
evolution-ews> [ 59%] Building C object src/EWS/addressbook/CMakeFiles/ebookbackendews.dir/ews-oab-decoder.c.o
evolution-ews> [ 59%] Built target module-microsoft365-backend
evolution-ews> [ 60%] Building C object src/EWS/addressbook/CMakeFiles/ebookbackendews.dir/e-book-backend-ews.c.o
evolution-ews> [ 61%] Building C object src/EWS/calendar/CMakeFiles/ews-m365.dir/e-cal-backend-ews-m365.c.o
evolution-ews> [ 61%] Building C object src/EWS/calendar/CMakeFiles/ews-m365.dir/__/__/Microsoft365/common/camel-m365-settings.c.o
evolution-ews> [ 61%] Generating camel-ews-enumtypes.h
evolution-ews> [ 62%] Generating camel-ews-enumtypes.c
evolution-ews> [ 63%] Building C object src/EWS/calendar/CMakeFiles/ews-m365.dir/__/__/Microsoft365/common/e-m365-connection.c.o
evolution-ews> [ 64%] Building C object src/EWS/camel/CMakeFiles/camelews-priv.dir/camel-ews-folder.c.o
evolution-ews> [ 64%] Building C object src/EWS/calendar/CMakeFiles/ews-m365.dir/__/__/Microsoft365/common/e-m365-json-utils.c.o
evolution-ews> [ 64%] Building C object src/EWS/addressbook/CMakeFiles/ebookbackendews.dir/e-book-backend-ews-factory.c.o
evolution-ews> [ 65%] Building C object src/EWS/registry/CMakeFiles/module-ews-backend.dir/module-ews-backend.c.o
evolution-ews> [ 66%] Linking C shared module libecalbackendmicrosoft365.so
evolution-ews> [ 66%] Building C object src/EWS/registry/CMakeFiles/module-ews-backend.dir/e-ews-backend.c.o
evolution-ews> [ 67%] Linking C shared module libebookbackendmicrosoft365.so
evolution-ews> [ 68%] Building C object src/EWS/calendar/CMakeFiles/ews-m365.dir/__/__/Microsoft365/common/e-m365-tz-utils.c.o
evolution-ews> [ 68%] Linking C shared library libcamelmicrosoft365-priv.so
evolution-ews> [ 68%] Built target ecalbackendmicrosoft365
evolution-ews> [ 68%] Building C object src/EWS/camel/CMakeFiles/camelews-priv.dir/camel-ews-message-info.c.o
evolution-ews> [ 69%] Building C object src/EWS/addressbook/CMakeFiles/ebookbackendews.dir/ews-oab-decompress.c.o
evolution-ews> [ 69%] Built target camelmicrosoft365-priv
evolution-ews> [ 70%] Building C object src/EWS/registry/CMakeFiles/module-ews-backend.dir/e-ews-backend-factory.c.o
evolution-ews> [ 70%] Built target ebookbackendmicrosoft365
evolution-ews> [ 70%] Building C object src/EWS/calendar/CMakeFiles/ews-m365.dir/__/__/Microsoft365/calendar/e-cal-backend-m365-utils.c.o
evolution-ews> [ 71%] Building C object src/EWS/camel/CMakeFiles/camelews-priv.dir/camel-ews-store-summary.c.o
evolution-ews> [ 71%] Building C object src/EWS/camel/CMakeFiles/camelews-priv.dir/camel-ews-store.c.o
evolution-ews> [ 71%] Building C object src/Microsoft365/camel/CMakeFiles/camelmicrosoft365.dir/camel-m365-provider.c.o
evolution-ews> [ 72%] Building C object src/EWS/calendar/CMakeFiles/ews-m365.dir/__/__/Microsoft365/calendar/e-cal-backend-m365-recur-blob.c.o
evolution-ews> [ 72%] Building C object src/EWS/registry/CMakeFiles/module-ews-backend.dir/__/__/Microsoft365/common/camel-m365-settings.c.o
evolution-ews> [ 72%] Building C object src/Microsoft365/evolution/CMakeFiles/module-microsoft365-configuration.dir/e-cal-config-m365.c.o
evolution-ews> [ 73%] Linking C shared module libcamelmicrosoft365.so
evolution-ews> [ 74%] Building C object src/EWS/camel/CMakeFiles/camelews-priv.dir/camel-ews-summary.c.o
evolution-ews> [ 74%] Built target camelmicrosoft365
evolution-ews> [ 75%] Building C object src/Microsoft365/evolution/CMakeFiles/module-microsoft365-configuration.dir/e-book-config-m365.c.o
evolution-ews> [ 75%] Building C object src/Microsoft365/evolution/CMakeFiles/module-microsoft365-configuration.dir/e-m365-comp-editor-extension.c.o
evolution-ews> [ 76%] Building C object src/Microsoft365/evolution/CMakeFiles/module-microsoft365-configuration.dir/e-m365-config-ui-extension.c.o
evolution-ews> [ 77%] Linking C shared module module-ews-backend.so
evolution-ews> [ 77%] Building C object src/EWS/camel/CMakeFiles/camelews-priv.dir/camel-ews-utils.c.o
evolution-ews> [ 77%] Linking C shared module libebookbackendews.so
evolution-ews> [ 77%] Built target module-ews-backend
evolution-ews> [ 78%] Building C object src/Microsoft365/evolution/CMakeFiles/module-microsoft365-configuration.dir/e-m365-edit-calendar-permissions.c.o
evolution-ews> [ 78%] Building C object src/EWS/camel/CMakeFiles/camelews-priv.dir/camel-ews-transport.c.o
evolution-ews> [ 78%] Building C object src/EWS/camel/CMakeFiles/camelews-priv.dir/camel-ews-enumtypes.c.o
evolution-ews> [ 78%] Built target ebookbackendews
evolution-ews> [ 79%] Building C object src/Microsoft365/evolution/CMakeFiles/module-microsoft365-configuration.dir/e-m365-ooo-notificator.c.o
evolution-ews> [ 79%] Building C object src/Microsoft365/evolution/CMakeFiles/module-microsoft365-configuration.dir/e-mail-config-m365-backend.c.o
evolution-ews> [ 80%] Building C object src/Microsoft365/evolution/CMakeFiles/module-microsoft365-configuration.dir/e-mail-config-m365-notebook.c.o
evolution-ews> [ 80%] Building C object src/Microsoft365/evolution/CMakeFiles/module-microsoft365-configuration.dir/e-mail-config-m365-ooo-page.c.o
evolution-ews> [ 81%] Building C object src/Microsoft365/evolution/CMakeFiles/module-microsoft365-configuration.dir/module-m365-configuration.c.o
evolution-ews> [ 82%] Linking C shared library libcamelews-priv.so
evolution-ews> [ 82%] Built target camelews-priv
evolution-ews> [ 85%] Building C object src/EWS/camel/CMakeFiles/camelews.dir/camel-ews-provider.c.o
evolution-ews> [ 84%] Building C object src/EWS/evolution/CMakeFiles/module-ews-configuration.dir/e-book-config-ews.c.o
evolution-ews> [ 85%] Building C object src/EWS/evolution/CMakeFiles/module-ews-configuration.dir/e-mail-config-ews-autodiscover.c.o
evolution-ews> [ 85%] Building C object src/EWS/evolution/CMakeFiles/module-ews-configuration.dir/module-ews-configuration.c.o
evolution-ews> [ 85%] Building C object src/EWS/evolution/CMakeFiles/module-ews-configuration.dir/e-cal-config-ews.c.o
evolution-ews> [ 85%] Building C object src/EWS/evolution/CMakeFiles/module-ews-configuration.dir/e-mail-config-ews-backend.c.o
evolution-ews> [ 86%] Building C object src/EWS/evolution/CMakeFiles/module-ews-configuration.dir/e-mail-config-ews-gal.c.o
evolution-ews> [ 86%] Building C object src/EWS/evolution/CMakeFiles/module-ews-configuration.dir/e-mail-config-ews-notebook.c.o
evolution-ews> [ 87%] Building C object src/EWS/evolution/CMakeFiles/module-ews-configuration.dir/e-mail-config-ews-oal-combo-box.c.o
evolution-ews> [ 87%] Linking C static library libews-m365.a
evolution-ews> [ 88%] Building C object src/EWS/evolution/CMakeFiles/module-ews-configuration.dir/e-mail-config-ews-delegates-page.c.o
evolution-ews> [ 88%] Linking C shared module module-microsoft365-configuration.so
evolution-ews> [ 88%] Built target ews-m365
evolution-ews> [ 88%] Building C object src/EWS/evolution/CMakeFiles/module-ews-configuration.dir/e-mail-config-ews-folder-sizes-page.c.o
evolution-ews> [ 88%] Linking C shared module libcamelews.so
evolution-ews> [ 88%] Built target camelews
evolution-ews> [ 89%] Building C object src/EWS/evolution/CMakeFiles/module-ews-configuration.dir/e-mail-config-ews-offline-options.c.o
evolution-ews> [ 89%] Built target module-microsoft365-configuration
evolution-ews> [ 89%] Building C object src/EWS/calendar/CMakeFiles/ecalbackendews.dir/e-cal-backend-ews.c.o
evolution-ews> [ 89%] Building C object src/EWS/evolution/CMakeFiles/module-ews-configuration.dir/e-mail-config-ews-ooo-page.c.o
evolution-ews> [ 90%] Building C object src/EWS/calendar/CMakeFiles/ecalbackendews.dir/e-cal-backend-ews-factory.c.o
evolution-ews> [ 91%] Building C object src/EWS/calendar/CMakeFiles/ecalbackendews.dir/e-cal-backend-ews-utils.c.o
evolution-ews> [ 92%] Building C object src/EWS/evolution/CMakeFiles/module-ews-configuration.dir/e-mail-formatter-ews-sharing-metadata.c.o
evolution-ews> [ 92%] Building C object src/EWS/evolution/CMakeFiles/module-ews-configuration.dir/e-mail-parser-ews-multipart-mixed.c.o
evolution-ews> [ 93%] Building C object src/EWS/evolution/CMakeFiles/module-ews-configuration.dir/e-mail-parser-ews-sharing-metadata.c.o
evolution-ews> [ 93%] Building C object src/EWS/evolution/CMakeFiles/module-ews-configuration.dir/e-mail-part-ews-sharing-metadata.c.o
evolution-ews> [ 94%] Building C object src/EWS/evolution/CMakeFiles/module-ews-configuration.dir/e-ews-comp-editor-extension.c.o
evolution-ews> [ 94%] Building C object src/EWS/evolution/CMakeFiles/module-ews-configuration.dir/e-ews-composer-extension.c.o
evolution-ews> [ 95%] Building C object src/EWS/evolution/CMakeFiles/module-ews-configuration.dir/e-ews-config-lookup.c.o
evolution-ews> [ 95%] Building C object src/EWS/evolution/CMakeFiles/module-ews-configuration.dir/e-ews-config-ui-extension.c.o
evolution-ews> [ 96%] Building C object src/EWS/evolution/CMakeFiles/module-ews-configuration.dir/e-ews-config-utils.c.o
evolution-ews> [ 96%] Building C object src/EWS/evolution/CMakeFiles/module-ews-configuration.dir/e-ews-edit-folder-permissions.c.o
evolution-ews> [ 97%] Building C object src/EWS/evolution/CMakeFiles/module-ews-configuration.dir/e-ews-search-user.c.o
evolution-ews> [ 97%] Building C object src/EWS/evolution/CMakeFiles/module-ews-configuration.dir/e-ews-subscribe-foreign-folder.c.o
evolution-ews> [ 98%] Building C object src/EWS/evolution/CMakeFiles/module-ews-configuration.dir/e-ews-ooo-notificator.c.o
evolution-ews> [ 98%] Building C object src/EWS/evolution/CMakeFiles/module-ews-configuration.dir/e-ews-photo-source.c.o
evolution-ews> [ 98%] Linking C shared module libecalbackendews.so
evolution-ews> [ 98%] Built target ecalbackendews
evolution-ews> [100%] Linking C shared module module-ews-configuration.so
evolution-ews> [100%] Built target module-ews-configuration
evolution-ews> Running phase: glibPreInstallPhase
evolution-ews> Running phase: installPhase
evolution-ews> install flags: -j12 SHELL=/nix/store/qsydfxm1vq6q9jac2kq3r8kn0xdmsldf-bash-5.3p3/bin/bash gsettingsschemadir=/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/gsettings-schemas/evolution-ews-3.58.1/glib-2.0/schemas/ install
evolution-ews> [  0%] Built target intltool-merge-cache
evolution-ews> [  1%] Built target configuration-error-files
evolution-ews> [ 25%] Built target gmo-files
evolution-ews> [ 27%] Built target gal-lzx-decompress-test
evolution-ews> [ 28%] Built target evolution-ews-common
evolution-ews> [ 28%] Built target appdata-org.gnome.Evolution-ews.metainfo.xml
evolution-ews> [ 30%] Built target oab-decode-test
evolution-ews> [ 30%] Built target appdata-files
evolution-ews> [ 36%] Built target evolution-microsoft365
evolution-ews> [ 48%] Built target evolution-ews
evolution-ews> [ 51%] Built target ebookbackendmicrosoft365
evolution-ews> [ 54%] Built target module-microsoft365-backend
evolution-ews> [ 57%] Built target ecalbackendmicrosoft365
evolution-ews> [ 61%] Built target camelmicrosoft365-priv
evolution-ews> [ 63%] Built target ebookbackendews
evolution-ews> [ 64%] Built target camelmicrosoft365
evolution-ews> [ 67%] Built target module-ews-backend
evolution-ews> [ 73%] Built target camelews-priv
evolution-ews> [ 77%] Built target ews-m365
evolution-ews> [ 78%] Built target camelews
evolution-ews> [ 80%] Built target ecalbackendews
evolution-ews> [ 85%] Built target module-microsoft365-configuration
evolution-ews> [100%] Built target module-ews-configuration
evolution-ews> Install the project...
evolution-ews> -- Install configuration: "Release"
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/metainfo/org.gnome.Evolution-ews.metainfo.xml
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/as/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/bn_IN/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/bs/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/ca/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/cs/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/da/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/de/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/el/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/en_GB/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/es/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/eu/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/fa/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/fr/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/gl/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/gu/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/hi/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/hr/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/hu/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/id/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/it/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/ja/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/ka/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/kn/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/lt/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/lv/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/mr/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/nb/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/nl/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/oc/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/or/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/pl/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/pt/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/pt_BR/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/ro/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/ru/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/sk/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/sl/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/sr/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/sr@latin/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/sv/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/ta/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/te/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/tr/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/uk/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/locale/zh_CN/LC_MESSAGES/evolution-ews.mo
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-ews/libevolution-ews-common.so
evolution-ews> -- Set non-toolchain portion of runtime path of "/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-ews/libevolution-ews-common.so" to "/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-ews:/nix/store/1sa4pgybjddaab2hlmalh25grw44s6aq-evolution-3.58.1/lib/evolution"
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-data-server/addressbook-backends/libebookbackendews.so
evolution-ews> -- Set non-toolchain portion of runtime path of "/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-data-server/addressbook-backends/libebookbackendews.so" to "/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-ews:/nix/store/1sa4pgybjddaab2hlmalh25grw44s6aq-evolution-3.58.1/lib/evolution"
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/evolution-data-server/ews/windowsZones.xml
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-data-server/calendar-backends/libecalbackendews.so
evolution-ews> -- Set non-toolchain portion of runtime path of "/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-data-server/calendar-backends/libecalbackendews.so" to "/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-ews:/nix/store/1sa4pgybjddaab2hlmalh25grw44s6aq-evolution-3.58.1/lib/evolution"
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-data-server/camel-providers/libcamelews.urls
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-ews/libcamelews-priv.so
evolution-ews> -- Set non-toolchain portion of runtime path of "/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-ews/libcamelews-priv.so" to "/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-ews:/nix/store/1sa4pgybjddaab2hlmalh25grw44s6aq-evolution-3.58.1/lib/evolution"
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-data-server/camel-providers/libcamelews.so
evolution-ews> -- Set non-toolchain portion of runtime path of "/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-data-server/camel-providers/libcamelews.so" to "/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-ews:/nix/store/1sa4pgybjddaab2hlmalh25grw44s6aq-evolution-3.58.1/lib/evolution"
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-ews/libevolution-ews.so
evolution-ews> -- Set non-toolchain portion of runtime path of "/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-ews/libevolution-ews.so" to "/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-ews:/nix/store/1sa4pgybjddaab2hlmalh25grw44s6aq-evolution-3.58.1/lib/evolution"
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/share/evolution/errors/module-ews-configuration.error
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution/modules/module-ews-configuration.so
evolution-ews> -- Set non-toolchain portion of runtime path of "/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution/modules/module-ews-configuration.so" to "/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-ews:/nix/store/1sa4pgybjddaab2hlmalh25grw44s6aq-evolution-3.58.1/lib/evolution"
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-data-server/registry-modules/module-ews-backend.so
evolution-ews> -- Set non-toolchain portion of runtime path of "/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-data-server/registry-modules/module-ews-backend.so" to "/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-ews:/nix/store/1sa4pgybjddaab2hlmalh25grw44s6aq-evolution-3.58.1/lib/evolution"
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-data-server/addressbook-backends/libebookbackendmicrosoft365.so
evolution-ews> -- Set non-toolchain portion of runtime path of "/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-data-server/addressbook-backends/libebookbackendmicrosoft365.so" to "/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-ews:/nix/store/1sa4pgybjddaab2hlmalh25grw44s6aq-evolution-3.58.1/lib/evolution"
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-data-server/calendar-backends/libecalbackendmicrosoft365.so
evolution-ews> -- Set non-toolchain portion of runtime path of "/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-data-server/calendar-backends/libecalbackendmicrosoft365.so" to "/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-ews:/nix/store/1sa4pgybjddaab2hlmalh25grw44s6aq-evolution-3.58.1/lib/evolution"
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-data-server/camel-providers/libcamelmicrosoft365.urls
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-ews/libcamelmicrosoft365-priv.so
evolution-ews> -- Set non-toolchain portion of runtime path of "/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-ews/libcamelmicrosoft365-priv.so" to "/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-ews:/nix/store/1sa4pgybjddaab2hlmalh25grw44s6aq-evolution-3.58.1/lib/evolution"
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-data-server/camel-providers/libcamelmicrosoft365.so
evolution-ews> -- Set non-toolchain portion of runtime path of "/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-data-server/camel-providers/libcamelmicrosoft365.so" to "/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-ews:/nix/store/1sa4pgybjddaab2hlmalh25grw44s6aq-evolution-3.58.1/lib/evolution"
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-ews/libevolution-microsoft365.so
evolution-ews> -- Set non-toolchain portion of runtime path of "/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-ews/libevolution-microsoft365.so" to "/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-ews:/nix/store/1sa4pgybjddaab2hlmalh25grw44s6aq-evolution-3.58.1/lib/evolution"
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution/modules/module-microsoft365-configuration.so
evolution-ews> -- Set non-toolchain portion of runtime path of "/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution/modules/module-microsoft365-configuration.so" to "/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-ews:/nix/store/1sa4pgybjddaab2hlmalh25grw44s6aq-evolution-3.58.1/lib/evolution"
evolution-ews> -- Installing: /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-data-server/registry-modules/module-microsoft365-backend.so
evolution-ews> -- Set non-toolchain portion of runtime path of "/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-data-server/registry-modules/module-microsoft365-backend.so" to "/nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-ews:/nix/store/1sa4pgybjddaab2hlmalh25grw44s6aq-evolution-3.58.1/lib/evolution"
evolution-ews> Running phase: dropIconThemeCache
evolution-ews> Running phase: fixupPhase
evolution-ews> shrinking RPATHs of ELF executables and libraries in /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1
evolution-ews> shrinking /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-ews/libevolution-ews-common.so
evolution-ews> shrinking /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-ews/libcamelews-priv.so
evolution-ews> shrinking /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-ews/libevolution-ews.so
evolution-ews> shrinking /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-ews/libcamelmicrosoft365-priv.so
evolution-ews> shrinking /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-ews/libevolution-microsoft365.so
evolution-ews> shrinking /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-data-server/addressbook-backends/libebookbackendews.so
evolution-ews> shrinking /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-data-server/addressbook-backends/libebookbackendmicrosoft365.so
evolution-ews> shrinking /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-data-server/calendar-backends/libecalbackendews.so
evolution-ews> shrinking /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-data-server/calendar-backends/libecalbackendmicrosoft365.so
evolution-ews> shrinking /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-data-server/camel-providers/libcamelews.so
evolution-ews> shrinking /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-data-server/camel-providers/libcamelmicrosoft365.so
evolution-ews> shrinking /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-data-server/registry-modules/module-ews-backend.so
evolution-ews> shrinking /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution-data-server/registry-modules/module-microsoft365-backend.so
evolution-ews> shrinking /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution/modules/module-ews-configuration.so
evolution-ews> shrinking /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib/evolution/modules/module-microsoft365-configuration.so
evolution-ews> checking for references to /build/ in /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1...
evolution-ews> patching script interpreter paths in /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1
evolution-ews> stripping (with command strip and flags -S -p) in  /nix/store/prv13988rpc2552c39inm55qq96apqid-evolution-ews-3.58.1/lib
```
```patch
diff --git a/pkgs/by-name/ev/evolution-ews/package.nix b/pkgs/by-name/ev/evolution-ews/package.nix
index 30cc9b084..79776d979 100644
--- a/pkgs/by-name/ev/evolution-ews/package.nix
+++ b/pkgs/by-name/ev/evolution-ews/package.nix
@@ -23,11 +23,11 @@
 
 stdenv.mkDerivation rec {
   pname = "evolution-ews";
-  version = "3.56.2";
+  version = "3.58.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    hash = "sha256-Hrfsz5TGuGGNa0XDICNQIJ21Z8SJEIrcICM8TRn48o8=";
+    hash = "sha256-EABr14/7fWQJxdAKVYvp3BkOhZS7miuXPi7AVhMWeCA=";
   };
 
   patches = [
```
