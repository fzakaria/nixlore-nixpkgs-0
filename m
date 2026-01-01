From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_28: unbreak builds
Date: Thu, 01 Jan 2026 19:50:41 +0000
Message-ID: <475643.c3704050618@nixpkgs.nixlore.dev>
In-Reply-To: <475643@nixpkgs.nixlore.dev>
References: <475643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475643#issuecomment-3704050618
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this PR broke nix on my systems (x86_64-linux). Build log of building /nix/store/w96qk7aj7jpflkj3qs7qa62sb646a8hi-nix-2.28.5.drv:
```
Running phase: unpackPhase
unpacking source archive /nix/store/76p1zhifqn8wzc397ldlf6pimkjlk5f0-source
source root is source
separate-debug-info: recording checksum of source files for debug support...
Running phase: patchPhase
patching script interpreter paths in tests
tests/functional/hash-convert.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
[...]
chmod: changing permissions of '/': Operation not permitted
```
