From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astal.source: 0-unstable-2025-11-26 -> 0-unstable-2026-06-01
Date: Tue, 03 Feb 2026 14:31:39 +0000
Message-ID: <486571.c3841684724@nixpkgs.nixlore.dev>
In-Reply-To: <486571@nixpkgs.nixlore.dev>
References: <486571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486571#issuecomment-3841684724
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 486571`
Commit: `dd072d9a8237c33553e2799043d562ca796b9b12`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- astal.cava
- hyprpanel

  :white_check_mark: 19 packages built:

- ags
- astal.apps
- astal.astal3
- astal.astal4
- astal.auth
- astal.battery
- astal.bluetooth
- astal.gjs
- astal.greet
- astal.hyprland
- astal.io
- astal.mpris
- astal.network
- astal.notifd
- astal.powerprofiles
- astal.river
- astal.source
- astal.tray
- astal.wireplumber

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- astal.cava
- hyprpanel

  :white_check_mark: 19 packages built:

- ags
- astal.apps
- astal.astal3
- astal.astal4
- astal.auth
- astal.battery
- astal.bluetooth
- astal.gjs
- astal.greet
- astal.hyprland
- astal.io
- astal.mpris
- astal.network
- astal.notifd
- astal.powerprofiles
- astal.river
- astal.source
- astal.tray
- astal.wireplumber

---

Error logs: `x86_64-linux`

astal.cava
<pre>WARNING: You should add the boolean check kwarg to the run_command call.
         It currently defaults to false,
         but it will default to true in meson 2.0.
         See also: https://github.com/mesonbuild/meson/issues/9300
Project name: astal-cava
Project version: 0.1.0
C compiler for the host machine: gcc (gcc 15.2.0 &quot;gcc (GCC) 15.2.0&quot;)
C linker for the host machine: gcc ld.bfd 2.44
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/rvp7qlpf5jqvdckjy1afjb6aha6j8dxg-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency libcava found: NO (tried pkgconfig and cmake)
Looking for a fallback subproject for the dependency libcava
ERROR: Subproject libcava is buildable: NO

meson.build:23:7: ERROR: Automatic wrap-based subproject downloading is disabled

A full log can be found at /build/astal-source-0-unstable-2026-01-30/lib/cava/build/meson-logs/meson-log.txt</pre>

---

Error logs: `aarch64-linux`

astal.cava
<pre>WARNING: You should add the boolean check kwarg to the run_command call.
         It currently defaults to false,
         but it will default to true in meson 2.0.
         See also: https://github.com/mesonbuild/meson/issues/9300
Project name: astal-cava
Project version: 0.1.0
C compiler for the host machine: gcc (gcc 15.2.0 &quot;gcc (GCC) 15.2.0&quot;)
C linker for the host machine: gcc ld.bfd 2.44
Host machine cpu family: aarch64
Host machine cpu: aarch64
Found pkg-config: YES (/nix/store/acidxar7778cz6rb9xa9plhjpqsxap2k-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency libcava found: NO (tried pkgconfig and cmake)
Looking for a fallback subproject for the dependency libcava
ERROR: Subproject libcava is buildable: NO

meson.build:23:7: ERROR: Automatic wrap-based subproject downloading is disabled

A full log can be found at /build/astal-source-0-unstable-2026-01-30/lib/cava/build/meson-logs/meson-log.txt</pre>
