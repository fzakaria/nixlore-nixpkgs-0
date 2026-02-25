From: "Mop-u" <Mop-u@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.edalize: 0.6.1 -> 0.6.4
Date: Wed, 25 Feb 2026 18:57:02 +0000
Message-ID: <494093.c3961335663@nixpkgs.nixlore.dev>
In-Reply-To: <494093@nixpkgs.nixlore.dev>
References: <494093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494093#issuecomment-3961335663
X-GitHub-Login: Mop-u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cocotb will now be dropped as a dependency if the version is < v2.1 and the python version is >= 3.14.

I feel like this is an acceptable compromise.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 494093`
Commit: `e92f6a5da6d99f8b70201db420b290a94133b50e`

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- fusesoc
- fusesoc.dist
- nixpkgs-manual
- python313Packages.edalize
- python313Packages.edalize.dist
- python314Packages.edalize
- python314Packages.edalize.dist
- silice
