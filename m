From: "igoutta" <igoutta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: clipper
Date: Tue, 14 Oct 2025 20:06:59 +0000
Message-ID: <450757.c3403432178@nixpkgs.nixlore.dev>
In-Reply-To: <450757@nixpkgs.nixlore.dev>
References: <450757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450757#issuecomment-3403432178
X-GitHub-Login: igoutta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why this is closed. Or how it works, but this stilll happened to me today.

I tried with `nix run nixpkgs#fritzing`

`error: Cannot build '/nix/store/rz731k737yj3c5dw83xhqp0m9cmhsqvm-Clipper-6.4.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/kqx62wd96x6r91n3dff8mbf4r3fg3sms-Clipper-6.4.2
       Last 19 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/rl6hj462h5lbdg0cdypqsn51gdp2b0pi-clipper_ver6.4.2.zip
       > source root is cpp
       > setting SOURCE_DATE_EPOCH to timestamp 1488194298 of file "cpp/clipper.hpp"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/kqx62wd96x6r91n3dff8mbf4r3fg3sms-Clipper-6.4.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/kqx62wd96x6r91n3dff8mbf4r3fg3sms-Clipper-6.4.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/kqx62wd96x6r91n3dff8mbf4r3fg3sms-Clipper-6.4.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/kqx62wd96x6r91n3dff8mbf4r3fg3sms-Clipper-6.4.2/share/doc/polyclipping -DCMAKE_INSTALL_INFODIR=/nix/store/kqx62wd96x6r91n3dff8mbf4r3fg3sms-Clipper-6.4.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/kqx62wd96x6r91n3dff8mbf4r3fg3sms-Clipper-6.4.2/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/kqx62wd96x6r91n3dff8mbf4r3fg3sms-Clipper-6.4.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/kqx62wd96x6r91n3dff8mbf4r3fg3sms-Clipper-6.4.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/kqx62wd96x6r91n3dff8mbf4r3fg3sms-Clipper-6.4.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/kqx62wd96x6r91n3dff8mbf4r3fg3sms-Clipper-6.4.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/kqx62wd96x6r91n3dff8mbf4r3fg3sms-Clipper-6.4.2
       > CMake Error at CMakeLists.txt:1 (CMAKE_MINIMUM_REQUIRED):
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
         nix log /nix/store/rz731k737yj3c5dw83xhqp0m9cmhsqvm-Clipper-6.4.2.drv
error: Cannot build '/nix/store/qjkws06bhavxy3597xflvgffw94bc4r8-fritzing-1.0.4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/vkkxrg88i8p9d7ag8mcqy09d6fpdqwi9-fritzing-1.0.4`

Btw, it didn't let me update neither q4wine or qstopmotion.
