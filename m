From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: add versions to unstable tag, add unstable updater
Date: Tue, 18 Nov 2025 22:34:11 +0000
Message-ID: <462998.c3549712076@nixpkgs.nixlore.dev>
In-Reply-To: <462998@nixpkgs.nixlore.dev>
References: <462998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462998#issuecomment-3549712076
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 462998`
Commit: [`364e6636b55198992a63001493b029071162c759`](https://github.com/NixOS/nixpkgs/commit/364e6636b55198992a63001493b029071162c759) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/364e6636b55198992a63001493b029071162c759..pull/462998/head))
Merge: [`23345d8ccb58e9afa240a7db8fe97ff77df1b69d`](https://github.com/NixOS/nixpkgs/commit/23345d8ccb58e9afa240a7db8fe97ff77df1b69d)

Logs: https://github.com/guylamar2006/nixpkgs-review-gha/actions/runs/19482195688

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- bfscripts
- crabfit-frontend
- joomscan
- linkwarden
- ricty
- rkdeveloptool
- rkdeveloptool-pine64
- waylogout
- wwcd

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- bfscripts
- crabfit-frontend
- joomscan
- ricty
- rkdeveloptool
- rkdeveloptool-pine64
- waylogout
- wwcd

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- rkdeveloptool-pine64

  :white_check_mark: 5 packages built:

- crabfit-frontend
- joomscan
- ricty
- rkdeveloptool
- wwcd

---

Error logs: `x86_64-darwin`

rkdeveloptool-pine64
<pre>The Meson build system
Version: 1.9.1
Source dir: /nix/build/nix-8335-4049969616/rkdeveloptool-17823e99898131a234ccdb39ad114dbaeebb7fc3
Build dir: /nix/build/nix-8335-4049969616/rkdeveloptool-17823e99898131a234ccdb39ad114dbaeebb7fc3/build
Build type: native build
Project name: rkdeveloptool
Project version: 1.0.0
C++ compiler for the host machine: clang++ (clang 21.1.2 &quot;clang version 21.1.2&quot;)
C++ linker for the host machine: clang++ ld64 954.16
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/1y5rd6if5c5ybfkmx6417lfwciy5zsf7-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency libusb-1.0 found: YES 1.0.29
Configuring config.h using configuration
Found CMake: /nix/store/50cyzhv59gzf62fyncqpgwmxdrdzx7aj-cmake-4.1.2/bin/cmake (4.1.2)
Run-time dependency udev found: NO (tried pkgconfig, framework and cmake)

meson.build:26:7: ERROR: Dependency &quot;udev&quot; not found, tried pkgconfig, framework and cmake

A full log can be found at /nix/build/nix-8335-4049969616/rkdeveloptool-17823e99898131a234ccdb39ad114dbaeebb7fc3/build/meson-logs/meson-log.txt</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- rkdeveloptool-pine64

  :white_check_mark: 5 packages built:

- crabfit-frontend
- joomscan
- ricty
- rkdeveloptool
- wwcd

---

Error logs: `aarch64-darwin`

rkdeveloptool-pine64
<pre>The Meson build system
Version: 1.9.1
Source dir: /nix/build/nix-8013-2938354057/rkdeveloptool-17823e99898131a234ccdb39ad114dbaeebb7fc3
Build dir: /nix/build/nix-8013-2938354057/rkdeveloptool-17823e99898131a234ccdb39ad114dbaeebb7fc3/build
Build type: native build
Project name: rkdeveloptool
Project version: 1.0.0
C++ compiler for the host machine: clang++ (clang 21.1.2 &quot;clang version 21.1.2&quot;)
C++ linker for the host machine: clang++ ld64 954.16
Host machine cpu family: aarch64
Host machine cpu: aarch64
Found pkg-config: YES (/nix/store/hcjg5lssxg44z5nx1vnc3yzhlw5arzdj-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency libusb-1.0 found: YES 1.0.29
Configuring config.h using configuration
Found CMake: /nix/store/y5q690ckylx7w0ixjn2s2yf2w0bvvb69-cmake-4.1.2/bin/cmake (4.1.2)
Run-time dependency udev found: NO (tried pkgconfig, framework and cmake)

meson.build:26:7: ERROR: Dependency &quot;udev&quot; not found, tried pkgconfig, framework and cmake

A full log can be found at /nix/build/nix-8013-2938354057/rkdeveloptool-17823e99898131a234ccdb39ad114dbaeebb7fc3/build/meson-logs/meson-log.txt</pre>
