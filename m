From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cynthion: build gateware bitstreams and moondancer firmware
Date: Wed, 15 Jul 2026 14:11:20 +0000
Message-ID: <430610.c4981550530@nixpkgs.nixlore.dev>
In-Reply-To: <430610@nixpkgs.nixlore.dev>
References: <430610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430610#issuecomment-4981550530
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cynthion fails on aarch64-darwin: the analyzer bitstream is marginal on timing and the stale nixpkgs yosys (0.62) synthesizes a ~10% slower netlist, so it misses the constraint. #542197 fixes it.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 430610`
Commit: `4c081d6dda1b79dee63d9e15113a48ad5c4195c8`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- cynthion (python314Packages.cynthion)
- python313Packages.cynthion
- python313Packages.luna-soc
- python314Packages.luna-soc

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- cynthion (python314Packages.cynthion)
- python313Packages.cynthion
- python313Packages.luna-soc
- python314Packages.luna-soc

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- cynthion (python314Packages.cynthion)
- python313Packages.cynthion

  :white_check_mark: 2 packages built:

- python313Packages.luna-soc
- python314Packages.luna-soc
