From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.f3d: fix src hash
Date: Tue, 30 Dec 2025 20:27:25 +0000
Message-ID: <475387.c3700503716@nixpkgs.nixlore.dev>
In-Reply-To: <475387@nixpkgs.nixlore.dev>
References: <475387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475387#issuecomment-3700503716
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #475387
- Attribute: `python3Packages.f3d`
- System: `x86_64-linux`

### Step 1: Build `.src`

- **Command**: `nix-build --no-out-link --substituters '' --expr 'with import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }; python3Packages.f3d.src'`
- **Status**: Exit Code: 0

src Build Logs
```
this derivation will be built:
  /nix/store/v9hz2q2qdhlavlvjp219d3mnd2mvf38v-source.drv
building '/nix/store/v9hz2q2qdhlavlvjp219d3mnd2mvf38v-source.drv'...
structuredAttrs is enabled

trying https://github.com/f3d-app/f3d/archive/refs/tags/v3.3.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
100  3125k 100  3125k   0     0  2800k     0   0:00:01  0:00:01 --:--:--  5991k
unpacking source archive /build/download.tar.gz
/nix/store/qy8dkmcdkl0ha2sn4rqq0p8qzcffwh2l-source

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.f3d'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
f3d> [ 86%] Building CXX object library/CMakeFiles/libf3d.dir/src/scene_impl.cxx.o
f3d> [ 86%] Building CXX object library/CMakeFiles/libf3d.dir/src/types.cxx.o
f3d> [ 87%] Building CXX object library/CMakeFiles/libf3d.dir/src/utils.cxx.o
f3d> [ 88%] Building CXX object library/CMakeFiles/libf3d.dir/src/window_impl.cxx.o
f3d> [ 89%] Linking CXX shared library ../lib/libf3d.so
f3d> [ 89%] Built target libf3d
f3d> [ 89%] Generating F3DIcon.h, F3DIcon.cxx
f3d> [ 90%] Building CXX object python/CMakeFiles/pyf3d.dir/F3DPythonBindings.cxx.o
f3d> [ 93%] Building CXX object application/CMakeFiles/f3d.dir/F3DOptionsTools.cxx.o
f3d> [ 93%] Building CXX object application/CMakeFiles/f3d.dir/F3DColorMapTools.cxx.o
f3d> [ 93%] Building CXX object application/CMakeFiles/f3d.dir/F3DConfigFileTools.cxx.o
f3d> [ 94%] Building CXX object application/CMakeFiles/f3d.dir/F3DIcon.cxx.o
f3d> [ 95%] Building CXX object application/CMakeFiles/f3d.dir/F3DPluginsTools.cxx.o
f3d> [ 95%] Building CXX object application/CMakeFiles/f3d.dir/F3DStarter.cxx.o
f3d> [ 96%] Building CXX object application/CMakeFiles/f3d.dir/F3DSystemTools.cxx.o
f3d> [ 97%] Building CXX object application/CMakeFiles/f3d.dir/main.cxx.o
f3d> [ 98%] Building CXX object application/CMakeFiles/f3d.dir/__/external/tinyfiledialogs/tinyfiledialogs.cxx.o
f3d> [ 99%] Linking CXX executable ../bin/f3d
f3d> [ 99%] Built target f3d
f3d> [ 99%] Generating ../f3d.1
f3d> [100%] Linking CXX shared module ../f3d/pyf3d.cpython-313-x86_64-linux-gnu.so
f3d> [100%] Built target man
f3d> [100%] Built target pyf3d
f3d> buildPhase completed in 36 seconds
f3d> Running phase: installPhase
f3d> install flags: -j24 SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash install
f3d> [  1%] Built target vtkextOCCT
f3d> [ 15%] Built target vtkext
f3d> [ 16%] Built target f3d-plugin-hdf
f3d> [ 18%] Built target f3d-plugin-occt
f3d> [ 19%] Built target vtkextAssimp
f3d> [ 24%] Built target vtkextNative
f3d> [ 26%] Built target vtkextUSD
f3d> [ 28%] Built target f3d-plugin-assimp
f3d> [ 30%] Built target f3d-plugin-native
f3d> [ 31%] Built target f3d-plugin-usd
f3d> [ 73%] Built target vtkextPrivate
f3d> [ 89%] Built target libf3d
f3d> [ 91%] Built target pyf3d
f3d> [100%] Built target f3d
f3d> [100%] Generating ../f3d.1
f3d> [100%] Built target man
f3d> Install the project...
f3d> -- Install configuration: "Release"
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/lib/libvtkext.so
f3d> -- Set non-toolchain portion of runtime path of "/nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/lib/libvtkext.so" to "$ORIGIN"
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/applications/f3d-plugin-native.desktop
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/thumbnailers/f3d-plugin-native.thumbnailer
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/f3d/plugins/native.json
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/applications/f3d-plugin-assimp.desktop
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/thumbnailers/f3d-plugin-assimp.thumbnailer
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/f3d/plugins/assimp.json
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/applications/f3d-plugin-hdf.desktop
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/thumbnailers/f3d-plugin-hdf.thumbnailer
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/f3d/plugins/hdf.json
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/applications/f3d-plugin-occt.desktop
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/thumbnailers/f3d-plugin-occt.thumbnailer
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/f3d/plugins/occt.json
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/lib/libvtkextUSD.a
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/applications/f3d-plugin-usd.desktop
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/thumbnailers/f3d-plugin-usd.thumbnailer
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/f3d/plugins/usd.json
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/lib/libf3d.so.3.3
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/lib/libf3d.so.3
f3d> -- Set non-toolchain portion of runtime path of "/nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/lib/libf3d.so.3.3" to "$ORIGIN"
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/lib/libf3d.so
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/man/man1/f3d.1.gz
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/bin/f3d
f3d> -- Set non-toolchain portion of runtime path of "/nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/bin/f3d" to "$ORIGIN/../lib"
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/applications/f3d.desktop
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/icons/hicolor/16x16/apps/f3d.png
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/icons/hicolor/24x24/apps/f3d.png
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/icons/hicolor/32x32/apps/f3d.png
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/icons/hicolor/48x48/apps/f3d.png
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/icons/hicolor/64x64/apps/f3d.png
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/icons/hicolor/256x256/apps/f3d.png
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/icons/hicolor/scalable/apps/f3d.svg
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/icons/HighContrast/scalable/apps/f3d.svg
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/bash-completion/completions/f3d
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/zsh/site-functions/_f3d
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/fish/vendor_completions.d/f3d.fish
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/metainfo/app.f3d.F3D.metainfo.xml
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/lib/python3.13/site-packages/f3d/pyf3d.cpython-313-x86_64-linux-gnu.so
f3d> -- Set non-toolchain portion of runtime path of "/nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/lib/python3.13/site-packages/f3d/pyf3d.cpython-313-x86_64-linux-gnu.so" to "$ORIGIN/../.."
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/lib/python3.13/site-packages/f3d/__init__.py
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/doc/F3D/LICENSE.md
f3d> -- Installing: /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/doc/F3D/THIRD_PARTY_LICENSES.md
f3d> Running phase: fixupPhase
f3d> Moving /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/share/man to /nix/store/aadw05n9fh6z6f6qwicbfirr4ywcj43x-f3d-3.3.0-man/share/man
f3d> shrinking RPATHs of ELF executables and libraries in /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0
f3d> shrinking /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/lib/libvtkext.so
f3d> shrinking /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/lib/libf3d.so.3.3
f3d> shrinking /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/lib/python3.13/site-packages/f3d/pyf3d.cpython-313-x86_64-linux-gnu.so
f3d> shrinking /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/bin/f3d
f3d> checking for references to /build/ in /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0...
f3d> patching script interpreter paths in /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0
f3d> stripping (with command strip and flags -S -p) in  /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/lib /nix/store/mc4n7441nrirkss7q32673xq4s0mddnf-f3d-3.3.0/bin
f3d> shrinking RPATHs of ELF executables and libraries in /nix/store/aadw05n9fh6z6f6qwicbfirr4ywcj43x-f3d-3.3.0-man
f3d> checking for references to /build/ in /nix/store/aadw05n9fh6z6f6qwicbfirr4ywcj43x-f3d-3.3.0-man...
f3d> gzipping man pages under /nix/store/aadw05n9fh6z6f6qwicbfirr4ywcj43x-f3d-3.3.0-man/share/man/
```
