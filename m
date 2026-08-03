From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bats: 1.12.0 -> 1.14.0
Date: Mon, 03 Aug 2026 17:09:57 +0000
Message-ID: <459569.r4846750371@nixpkgs.nixlore.dev>
In-Reply-To: <459569@nixpkgs.nixlore.dev>
References: <459569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459569#pullrequestreview-4846750371
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Manually confirmed package tests locally with `nix-build -A bats.tests`.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist

  :x: 1 package failed to build:

- packcc

  :white_check_mark: 9 packages built:

- bash-preexec
- bats
- crypt4gh
- crypt4gh.dist
- locate-dominating-file
- python313Packages.crypt4gh
- python313Packages.crypt4gh.dist
- python314Packages.crypt4gh
- python314Packages.crypt4gh.dist

`packcc` failure above is ~expected since:
- https://github.com/NixOS/nixpkgs/pull/507453

Reviewed-by: abathur <abathur@users.noreply.github.com>
