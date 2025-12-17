From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdcc: fix build with gcc15
Date: Wed, 17 Dec 2025 20:43:46 +0000
Message-ID: <471797.c3667082697@nixpkgs.nixlore.dev>
In-Reply-To: <471797@nixpkgs.nixlore.dev>
References: <471797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471797#issuecomment-3667082697
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 471797`
Commit: `f964859cf99dbc211a44b277907981586781c689`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- collectd
- glasgow
- glasgow.dist

  :white_check_mark: 14 packages built:

- libfx2 (python313Packages.fx2)
- libfx2.dist (python313Packages.fx2.dist)
- libsigrok
- pulseview
- python313Packages.sigrok
- python314Packages.fx2
- python314Packages.fx2.dist
- python314Packages.sigrok
- sdcc
- sdcc.doc
- sdcc.man
- sigrok-cli
- sigrok-firmware-fx2lafw
- smuview

---

`collectd` failed on `dev86` and `OVMF`
`glasgow` failed on `gtkwave`

All seem unrelated.
