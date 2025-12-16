From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkrun-efi: 1.15.1 -> 1.16.0
Date: Tue, 16 Dec 2025 01:55:36 +0000
Message-ID: <470866.c3658366993@nixpkgs.nixlore.dev>
In-Reply-To: <470866@nixpkgs.nixlore.dev>
References: <470866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470866#issuecomment-3658366993
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 470866`
Commit: `4ee19006c8ad2d697a34d8d7f2b888315778139c`

---
### `aarch64-darwin`

  :x: 16 packages failed to build:

- ansible-builder (python313Packages.ansible-builder)
- ansible-builder.dist (python313Packages.ansible-builder.dist)
- ansible-navigator
- ansible-navigator.dist
- krunkit
- libkrun-efi
- libkrun-efi.dev
- out-of-tree
- podman
- podman-desktop
- podman.man
- python312Packages.ansible-builder
- python312Packages.ansible-builder.dist
- ramalama
- ramalama.dist
- sh4d0wup

---

Error logs: `aarch64-darwin`

libkrun-efi
<pre>   Compiling libkrun v1.16.0 (/nix/var/nix/builds/nix-98395-1120299846/source/src/libkrun)
   Compiling rand_chacha v0.9.0
   Compiling rand v0.9.2
   Compiling vsock v0.5.1
   Compiling env_filter v0.1.3
   Compiling nitro v0.1.0 (/nix/var/nix/builds/nix-98395-1120299846/source/src/nitro)
   Compiling cpuid v0.1.0 (/nix/var/nix/builds/nix-98395-1120299846/source/src/cpuid)
   Compiling krun_display v0.1.0 (/nix/var/nix/builds/nix-98395-1120299846/source/src/krun_display)
   Compiling krun_input v0.1.0 (/nix/var/nix/builds/nix-98395-1120299846/source/src/krun_input)
   Compiling bincode v1.3.3
   Compiling env_logger v0.11.8
   Compiling devices v0.1.0 (/nix/var/nix/builds/nix-98395-1120299846/source/src/devices)
error: couldn&#x27;t read `src/devices/src/virtio/fs/macos/../../../../../../init/init`: No such file or directory (os error 2)
  --&gt; src/devices/src/virtio/fs/macos/passthrough.rs:38:29
   |
38 | static INIT_BINARY: &amp;[u8] = include_bytes!(&quot;../../../../../../init/init&quot;);
   |                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

error: could not compile `devices` (lib) due to 1 previous error
make: *** [Makefile:110: target/release/libkrun-efi.1.16.0.dylib] Error 101</pre>
