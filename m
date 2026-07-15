From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blender: 5.1.2 -> 5.2.0, various fixes
Date: Wed, 15 Jul 2026 15:03:25 +0000
Message-ID: <541752.c4982090500@nixpkgs.nixlore.dev>
In-Reply-To: <541752@nixpkgs.nixlore.dev>
References: <541752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541752#issuecomment-4982090500
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

all failures appear to be already failing on nixos-unstable on Hydra.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `fab8604004f3fad618e0ac36e236b0d845d8edba`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- exhibit
- f3d
- python313Packages.f3d
- python314Packages.f3d
- vtk_9_6

  :white_check_mark: 7 packages built:

- blender
- blendfarm
- openshadinglanguage (python314Packages.openshadinglanguage)
- openusd
- python313Packages.openshadinglanguage
- python313Packages.openusd
- python314Packages.openusd
