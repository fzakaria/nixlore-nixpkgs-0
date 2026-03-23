From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayimg: 4.7 -> 5.2
Date: Mon, 23 Mar 2026 05:40:59 +0000
Message-ID: <502408.c4108146773@nixpkgs.nixlore.dev>
In-Reply-To: <502408@nixpkgs.nixlore.dev>
References: <502408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502408#issuecomment-4108146773
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 502408`
Commit: `824a7007054427b0cbf63134ad410c773ada9c15`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- swayimg

---

Error logs: `x86_64-linux`

swayimg
<pre>Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/d0immrndpxnhx32vcfbxngmnf7hmqyc3-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency xkbcommon found: YES 1.13.1
Run-time dependency fontconfig found: YES 2.17.1
Run-time dependency freetype2 found: YES 26.2.20
Run-time dependency threads found: YES
Run-time dependency luajit found: YES 2.1.1741730670
Run-time dependency wayland-client found: YES 1.24.0
Run-time dependency wayland-protocols found: YES 1.47
Build-time dependency wayland-scanner found: YES 1.24.0
Program /nix/store/pbhp0i7vm9257lav5sl6ibjzf7125ffp-wayland-scanner-1.24.0-bin/bin/wayland-scanner found: YES (/nix/store/pbhp0i7vm9257lav5sl6ibjzf7125ffp-wayland-scanner-1.24.0-bin/bin/wayland-scanner)
Run-time dependency libdrm found: YES 2.4.131
Dependency OpenEXR found: NO. Found 3.3.5 but need: &#x27;&gt;=3.4&#x27;
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency openexr found: NO

meson.build:90:6: ERROR: Dependency lookup for OpenEXR with method &#x27;pkgconfig&#x27; failed: Invalid version, need &#x27;OpenEXR&#x27; [&#x27;&gt;=3.4&#x27;] found &#x27;3.3.5&#x27;.

A full log can be found at /build/source/build/meson-logs/meson-log.txt</pre>
