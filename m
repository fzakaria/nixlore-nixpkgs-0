From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waffle: update src.owner
Date: Tue, 23 Dec 2025 02:49:58 +0000
Message-ID: <472980.c3684858320@nixpkgs.nixlore.dev>
In-Reply-To: <472980@nixpkgs.nixlore.dev>
References: <472980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472980#issuecomment-3684858320
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #472980
- Attribute: `waffle`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).waffle.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/ki7dlq3grm1890b5iyxsbj2z5zcxl5dg-source.drv
building '/nix/store/ki7dlq3grm1890b5iyxsbj2z5zcxl5dg-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://gitlab.freedesktop.org/api/v4/projects/Mesa%2Fwaffle/repository/archive.tar.gz?sha=v1.8.1
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source> 100 394353   0 394353   0     0 278220     0  --:--:--  0:00:01 --:--:-- 278105
source> unpacking source archive /build/archive.tar.gz?sha=v1.8.1

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).waffle'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
waffle> Installing /build/source/doc/release-notes/waffle-0.1.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-0.2.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-0.3.0.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-0.3.1.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.0.0.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.0.1.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.1.0.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.1.1.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.1.2.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.2.0.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.2.1.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.2.2.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.2.3-announcement.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.3.0-announcement.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.3.0.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.4.0-rc1.announce.eml to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.4.0-rc1.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.4.0.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.4.1.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.4.2.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.4.3.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.4.4.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.5.0-rc1.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.5.0-rc2.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.5.0.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.5.1.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.5.2.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.6.0.md to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.6.1.md to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.6.2.md to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.6.3.md to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.7.0.md to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.7.1.md to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.7.2.md to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.8.0.md to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.8.1.md to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing subdir /build/source/doc/release-notes to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-0.1.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-0.2.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-0.3.0.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-0.3.1.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.0.0.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.0.1.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.1.0.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.1.1.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.1.2.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.2.0.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.2.1.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.2.2.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.2.3-announcement.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.3.0-announcement.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.3.0.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.4.0-rc1.announce.eml to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.4.0-rc1.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.4.0.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.4.1.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.4.2.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.4.3.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.4.4.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.5.0-rc1.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.5.0-rc2.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.5.0.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.5.1.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.5.2.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.6.0.md to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.6.1.md to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.6.2.md to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.6.3.md to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.7.0.md to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.7.1.md to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.7.2.md to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.8.0.md to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing /build/source/doc/release-notes/waffle-1.8.1.md to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/release-notes
waffle> Installing src/waffle/libwaffle-1.so.0.8.1 to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/lib
waffle> Installing src/utils/wflinfo to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/bin
waffle> Installing /build/source/include/waffle-1/waffle.h to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/include/waffle-1
waffle> Installing /build/source/include/waffle-1/waffle_gbm.h to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/include/waffle-1
waffle> Installing /build/source/include/waffle-1/waffle_glx.h to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/include/waffle-1
waffle> Installing /build/source/include/waffle-1/waffle_surfaceless_egl.h to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/include/waffle-1
waffle> Installing /build/source/include/waffle-1/waffle_wayland.h to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/include/waffle-1
waffle> Installing /build/source/include/waffle-1/waffle_x11_egl.h to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/include/waffle-1
waffle> Installing /build/source/build/include/waffle_version.h to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/include/waffle-1
waffle> Installing /build/source/shell-completion/zsh/_wflinfo to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/zsh/site-functions
waffle> Installing /build/source/README.md to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1
waffle> Installing /build/source/LICENSE.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1
waffle> Installing /build/source/HACKING.txt to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1
waffle> Installing /build/source/third_party/threads/LICENSE to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1
waffle> Installing /build/source/build/meson-private/waffle-1.pc to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/lib/pkgconfig
waffle> Installing /build/source/examples/Makefile.example to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/examples
waffle> Installing /build/source/examples/gl_basic.c to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/examples
waffle> Installing /build/source/examples/simple-x11-egl.c to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/share/doc/waffle1/examples
waffle> Installing symlink pointing to libwaffle-1.so.0.8.1 to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/lib/libwaffle-1.so.0
waffle> Installing symlink pointing to libwaffle-1.so.0 to /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/lib/libwaffle-1.so
waffle> Running phase: fixupPhase
waffle> shrinking RPATHs of ELF executables and libraries in /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1
waffle> shrinking /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/lib/libwaffle-1.so.0.8.1
waffle> shrinking /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/bin/.wflinfo-wrapped
waffle> checking for references to /build/ in /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1...
waffle> patching script interpreter paths in /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1
waffle> stripping (with command strip and flags -S -p) in  /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/lib /nix/store/ah8gw3ilyzwmlv5bl3b1lrq6kb5rvgp5-waffle-1.8.1/bin
```
