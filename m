From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astal.source: 0-unstable-2025-10-09 -> 0-unstable-2025-10-18
Date: Sun, 19 Oct 2025 19:05:18 +0000
Message-ID: <453430.c3419884185@nixpkgs.nixlore.dev>
In-Reply-To: <453430@nixpkgs.nixlore.dev>
References: <453430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453430#issuecomment-3419884185
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 453430`
Commit: `dced4c3dafc28cb3717e44e3ceb7d69078f3e3b8`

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
<pre>         It currently defaults to false,
         but it will default to true in meson 2.0.
         See also: https://github.com/mesonbuild/meson/issues/9300
Project name: astal-cava
Project version: 0.1.0
C compiler for the host machine: gcc (gcc 14.3.0 &quot;gcc (GCC) 14.3.0&quot;)
C linker for the host machine: gcc ld.bfd 2.44
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/k9s1w95rqfr14lb5xms1lwzrq1yiinzz-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Dependency cava found: NO. Found 0.10.4 but need: &#x27;&gt;=0.10.6&#x27;
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency cava found: NO (tried pkgconfig and cmake)
Looking for a fallback subproject for the dependency cava
ERROR: Subproject cava is buildable: NO

meson.build:23:7: ERROR: Automatic wrap-based subproject downloading is disabled

A full log can be found at /build/astal-source-0-unstable-2025-10-18/lib/cava/build/meson-logs/meson-log.txt</pre>

---

Error logs: `aarch64-linux`

astal.cava
<pre>         It currently defaults to false,
         but it will default to true in meson 2.0.
         See also: https://github.com/mesonbuild/meson/issues/9300
Project name: astal-cava
Project version: 0.1.0
C compiler for the host machine: gcc (gcc 14.3.0 &quot;gcc (GCC) 14.3.0&quot;)
C linker for the host machine: gcc ld.bfd 2.44
Host machine cpu family: aarch64
Host machine cpu: aarch64
Found pkg-config: YES (/nix/store/c24kkf2c8widzv6psrqx2wcjl2vbq2rc-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Dependency cava found: NO. Found 0.10.4 but need: &#x27;&gt;=0.10.6&#x27;
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency cava found: NO (tried pkgconfig and cmake)
Looking for a fallback subproject for the dependency cava
ERROR: Subproject cava is buildable: NO

meson.build:23:7: ERROR: Automatic wrap-based subproject downloading is disabled

A full log can be found at /build/astal-source-0-unstable-2025-10-18/lib/cava/build/meson-logs/meson-log.txt</pre>
