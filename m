From: "generic-internet-user" <generic-internet-user@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: brlaser
Date: Tue, 07 Oct 2025 14:15:44 +0000
Message-ID: <449475.c3377104678@nixpkgs.nixlore.dev>
In-Reply-To: <449475@nixpkgs.nixlore.dev>
References: <449475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449475#issuecomment-3377104678
X-GitHub-Login: generic-internet-user
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Me too...
```
error: builder for '/nix/store/v4imhgy6bcns0128dm3rr7zz53g13qn5-brlaser-6.2.7.drv' failed with exit code 1;
       last 18 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/xy7s5pvkf8zrdjcxvnfhh5yn6sw0bdml-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/xw77ck0psjddffhli4y05ry5xma9hfkz-brlaser-6.2.7/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/xw77ck0psjddffhli4y05ry5xma9hfkz-brlaser-6.2.7/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/xw77ck0psjddffhli4y05ry5xma9hfkz-brlaser-6.2.7/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/xw77ck0psjddffhli4y05ry5xma9hfkz-brlaser-6.2.7/share/doc/brlaser -DCMAKE_INSTALL_INFODIR=/nix/store/xw77ck0psjddffhli4y05ry5xma9hfkz-brlaser-6.2.7/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/xw77ck0psjddffhli4y05ry5xma9hfkz-brlaser-6.2.7/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/xw77ck0psjddffhli4y05ry5xma9hfkz-brlaser-6.2.7/include -DCMAKE_INSTALL_SBINDIR=/nix/store/xw77ck0psjddffhli4y05ry5xma9hfkz-brlaser-6.2.7/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/xw77ck0psjddffhli4y05ry5xma9hfkz-brlaser-6.2.7/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/xw77ck0psjddffhli4y05ry5xma9hfkz-brlaser-6.2.7/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/xw77ck0psjddffhli4y05ry5xma9hfkz-brlaser-6.2.7 -DCUPS_SERVER_BIN=lib/cups -DCUPS_DATA_DIR=share/cups
       > CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
       >   Compatibility with CMake < 3.5 has been removed from CMake.
       >
       >   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
       >   to tell CMake that the project requires at least <min> but has been updated
       >   to work with policies introduced by <max> or earlier.
       >
       >   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/v4imhgy6bcns0128dm3rr7zz53g13qn5-brlaser-6.2.7.drv
error: 1 dependencies of derivation '/nix/store/54f42qm9c3v1f8ma3wckzj4kz29j6z7b-cups-progs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/625hs0ddcak0mimy6xvrm15csywr8jn8-hwdb.bin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/68axm8ndajscds9h0gq0pvqph2zbdljv-hwdb.bin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jrf941p1j0xirgi5pya71paw3frvwy5n-udev-rules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yg5xpk4hwsq85pskwnbxw3gqc0idm6ks-udev-rules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1kj3949qvgdz08sqkkc5c7iphlkqhn3s-etc.drv' failed to build
```
