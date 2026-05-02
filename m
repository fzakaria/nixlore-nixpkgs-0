From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcava: 0.10.6 -> 0.10.7
Date: Sat, 02 May 2026 10:44:28 +0000
Message-ID: <500631.c4363617919@nixpkgs.nixlore.dev>
In-Reply-To: <500631@nixpkgs.nixlore.dev>
References: <500631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500631#issuecomment-4363617919
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 500631`
Commit: `fa013da5cdd6b4dbfb65aacea3a686a77b486b3e`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- astal.cava
- hyprpanel

  :white_check_mark: 1 package built:

- libcava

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
C linker for the host machine: gcc ld.bfd 2.46
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/v7mjkia7ki79s5i24ldbzq1khalhgzk0-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency cava found: NO (tried pkgconfig and cmake)
Looking for a fallback subproject for the dependency cava
ERROR: Subproject cava is buildable: NO

meson.build:23:7: ERROR: Automatic wrap-based subproject downloading is disabled

A full log can be found at /build/astal-source-0-unstable-2025-11-26/lib/cava/build/meson-logs/meson-log.txt</pre>
