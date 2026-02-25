From: "Mop-u" <Mop-u@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.edalize: 0.6.1 -> 0.6.4
Date: Wed, 25 Feb 2026 17:56:21 +0000
Message-ID: <494093.c3960993894@nixpkgs.nixlore.dev>
In-Reply-To: <494093@nixpkgs.nixlore.dev>
References: <494093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494093#issuecomment-3960993894
X-GitHub-Login: Mop-u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building fails for edalize on python 3.14 due to the cocotb dependency.
`RuntimeError: cocotb 2.0.1 only supports a maximum Python version of 3.13.`
According to [this comment](https://github.com/cocotb/cocotb/issues/4708#issuecomment-2923059120) cocotb won't be supporting 3.14 until version 2.1, which isn't out yet.

Easiest thing to do is probably to just drop the dependency and leave it up to the user to add cocotb to their environment.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 494093`
Commit: `ed231b07fcde8a5c21ec506aa6a91043d661b146`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.edalize
- python314Packages.edalize.dist

  :white_check_mark: 6 packages built:

- fusesoc
- fusesoc.dist
- nixpkgs-manual
- python313Packages.edalize
- python313Packages.edalize.dist
- silice
