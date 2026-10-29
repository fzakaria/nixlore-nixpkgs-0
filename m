From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshadinglanguage: 1.15.6.0 -> 1.15.8.0, fix LLVM 23 compatibility
Date: Thu, 29 Oct 2026 14:01:03 +0000
Message-ID: <576221.c6498739102@nixpkgs.nixlore.dev>
In-Reply-To: <576221@nixpkgs.nixlore.dev>
References: <576221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576221#issuecomment-6498739102
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

blender-oneapi failing due to unified-memory-framework pkg failing (on master, [hydra](https://hydra.nixos.org/build/350816802))

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `770b61bce86e8a154f1d7a8e916902a2b872862b`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- blender-oneapi

  ✅ 12 packages built:

- openshadinglanguage (python314Packages.openshadinglanguage)
- python313Packages.openshadinglanguage
- python313Packages.openusd
- python314Packages.openusd
- blender
- openusd
- python314Packages.f3d
- exhibit
- blendfarm
- python313Packages.f3d
- f3d
- vtk_9_6
