From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-tools: init at 2.0.4
Date: Tue, 12 Aug 2025 12:44:59 +0000
Message-ID: <432725.c3179184143@nixpkgs.nixlore.dev>
In-Reply-To: <432725@nixpkgs.nixlore.dev>
References: <432725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432725#issuecomment-3179184143
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Then you should probably remove the executable in `$out/bin` in `postInstall`.
> 
> Then my next PR will be to activate the `gz-cmake` cli capabilities.

Maybe, gz-cmake doesn't provide a mainprogram?
```sh

error: builder for '/nix/store/kmzbxb1y1vympkhg6hqaxzbm7py3nr7y-gz-cmake-4.2.0.drv' failed with exit code 2;
       last 25 log lines:
       > -- Installing: /nix/store/w635qr3zqsmkjrg5lbnq3maw87zfn04y-gz-cmake-4.2.0/share/cmake/gz-cmake4/cmake4/GzSanitizers.cmake
       > -- Installing: /nix/store/w635qr3zqsmkjrg5lbnq3maw87zfn04y-gz-cmake-4.2.0/share/cmake/gz-cmake4/cmake4/GzSetCompilerFlags.cmake
       > -- Installing: /nix/store/w635qr3zqsmkjrg5lbnq3maw87zfn04y-gz-cmake-4.2.0/share/cmake/gz-cmake4/cmake4/GzStringAppend.cmake
       > -- Installing: /nix/store/w635qr3zqsmkjrg5lbnq3maw87zfn04y-gz-cmake-4.2.0/share/cmake/gz-cmake4/cmake4/GzUtils.cmake
       > -- Installing: /nix/store/w635qr3zqsmkjrg5lbnq3maw87zfn04y-gz-cmake-4.2.0/share/cmake/gz-cmake4/cmake4/JoinPaths.cmake
       > -- Installing: /nix/store/w635qr3zqsmkjrg5lbnq3maw87zfn04y-gz-cmake-4.2.0/share/cmake/gz-cmake4/cmake4/Export.hh.in
       > -- Installing: /nix/store/w635qr3zqsmkjrg5lbnq3maw87zfn04y-gz-cmake-4.2.0/share/cmake/gz-cmake4/cmake4/cmake_uninstall.cmake.in
       > -- Installing: /nix/store/w635qr3zqsmkjrg5lbnq3maw87zfn04y-gz-cmake-4.2.0/share/cmake/gz-cmake4/cmake4/cpack_options.cmake.in
       > -- Installing: /nix/store/w635qr3zqsmkjrg5lbnq3maw87zfn04y-gz-cmake-4.2.0/share/cmake/gz-cmake4/cmake4/gz-all-config.cmake.in
       > -- Installing: /nix/store/w635qr3zqsmkjrg5lbnq3maw87zfn04y-gz-cmake-4.2.0/share/cmake/gz-cmake4/cmake4/gz-component-config.cmake.in
       > -- Installing: /nix/store/w635qr3zqsmkjrg5lbnq3maw87zfn04y-gz-cmake-4.2.0/share/cmake/gz-cmake4/cmake4/gz-config.cmake.in
       > -- Installing: /nix/store/w635qr3zqsmkjrg5lbnq3maw87zfn04y-gz-cmake-4.2.0/share/cmake/gz-cmake4/cmake4/gz_auto_headers.hh.in
       > -- Installing: /nix/store/w635qr3zqsmkjrg5lbnq3maw87zfn04y-gz-cmake-4.2.0/share/cmake/gz-cmake4/cmake4/upload_doc.sh.in
       > -- Installing: /nix/store/w635qr3zqsmkjrg5lbnq3maw87zfn04y-gz-cmake-4.2.0/share/cmake/gz-cmake4/cmake4/version_info.json.in
       > -- Installing: /nix/store/w635qr3zqsmkjrg5lbnq3maw87zfn04y-gz-cmake-4.2.0/share/cmake/gz-cmake4/cmake4/pkgconfig/gz-component.pc.in
       > -- Installing: /nix/store/w635qr3zqsmkjrg5lbnq3maw87zfn04y-gz-cmake-4.2.0/share/cmake/gz-cmake4/cmake4/pkgconfig/gz.pc.in
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/w635qr3zqsmkjrg5lbnq3maw87zfn04y-gz-cmake-4.2.0
       > checking for references to /build/ in /nix/store/w635qr3zqsmkjrg5lbnq3maw87zfn04y-gz-cmake-4.2.0...
       > patching script interpreter paths in /nix/store/w635qr3zqsmkjrg5lbnq3maw87zfn04y-gz-cmake-4.2.0
       > /nix/store/w635qr3zqsmkjrg5lbnq3maw87zfn04y-gz-cmake-4.2.0/share/gz/gz-cmake4/tools/doc_check.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
       > stripping (with command strip and flags -S -p) in  /nix/store/w635qr3zqsmkjrg5lbnq3maw87zfn04y-gz-cmake-4.2.0/lib
       > Running phase: installCheckPhase
       > Executing versionCheckPhase
       > versionCheckHook: /nix/store/w635qr3zqsmkjrg5lbnq3maw87zfn04y-gz-cmake-4.2.0/bin/gz was not found, or is not an executable
       For full logs, run:
         nix log /nix/store/kmzbxb1y1vympkhg6hqaxzbm7py3nr7y-gz-cmake-4.2.0.drv
```
