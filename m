From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: use stdenv.mkDerivation instead of qt5.mkDerivation
Date: Sat, 31 Jan 2026 08:59:44 +0000
Message-ID: <483875.c3827956780@nixpkgs.nixlore.dev>
In-Reply-To: <483875@nixpkgs.nixlore.dev>
References: <483875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483875#issuecomment-3827956780
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 483875`
Commit: `1b745789c09457d2487377027917a9b4a913d533`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- recoll-nox

  :white_check_mark: 22 packages built:

- anilibria-winmaclinux
- cockatrice
- coreboot-configurator
- faust2sc
- foxdot (python313Packages.foxdot)
- foxdot.dist (python313Packages.foxdot.dist)
- pokerth
- pokerth-server
- pothos
- recoll (python313Packages.recoll)
- python314Packages.foxdot
- python314Packages.foxdot.dist
- python314Packages.recoll
- qFlipper
- sonic-pi
- supercollider
- supercollider-with-plugins
- supercollider-with-sc3-plugins
- supercolliderPlugins.sc3-plugins
- supercollider_scel
- teamviewer
- teamviewer.dev

---

Error logs: `x86_64-linux`

recoll-nox
<pre>Version: 1.9.1
Source dir: /build/recoll-1.43.9
Build dir: /build/recoll-1.43.9/build
Build type: native build
Project name: recoll
Project version: 1.43.9
C compiler for the host machine: gcc (gcc 15.2.0 &quot;gcc (GCC) 15.2.0&quot;)
C linker for the host machine: gcc ld.bfd 2.44
C++ compiler for the host machine: g++ (gcc 15.2.0 &quot;g++ (GCC) 15.2.0&quot;)
C++ linker for the host machine: g++ ld.bfd 2.44
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/rvp7qlpf5jqvdckjy1afjb6aha6j8dxg-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency libxml-2.0 found: NO (tried pkgconfig)

meson.build:49:9: ERROR: Dependency &quot;libxml-2.0&quot; not found, tried pkgconfig

A full log can be found at /build/recoll-1.43.9/build/meson-logs/meson-log.txt</pre>
