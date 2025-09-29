From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: fix build with gcc15
Date: Mon, 29 Sep 2025 12:24:39 +0000
Message-ID: <447159.c3346651764@nixpkgs.nixlore.dev>
In-Reply-To: <447159@nixpkgs.nixlore.dev>
References: <447159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447159#issuecomment-3346651764
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 447159`
Commit: `286d6359dae47f1627736bcb70e6fd43c56c8504`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- quake3arena
- quake3arena-hires

  :white_check_mark: 6 packages built:

- ioq3-scion
- ioquake3
- mumble
- quake3demo
- quake3demo-hires
- wahay

---

`quake3arena{,-hires}` packages depend on `requireFile` (game files from CD-ROM) I do not have, so failure is expected.
