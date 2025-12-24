From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-sat: 1.8.dev24 -> 1.8.dev25
Date: Wed, 24 Dec 2025 23:49:24 +0000
Message-ID: <451052.c3690620778@nixpkgs.nixlore.dev>
In-Reply-To: <451052@nixpkgs.nixlore.dev>
References: <451052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451052#issuecomment-3690620778
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned above, `portmod` was failing before.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 451052`
Commit: `cf8f79b9e84ed328d33e2ea71a9e8b4aa1661be6`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- portmod
- portmod.dist

  :white_check_mark: 4 packages built:

- python312Packages.python-sat
- python312Packages.python-sat.dist
- python313Packages.python-sat
- python313Packages.python-sat.dist
