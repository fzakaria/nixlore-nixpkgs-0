From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.klayout: 0.30.4.post1 -> 0.30.5
Date: Tue, 03 Feb 2026 15:29:58 +0000
Message-ID: <482632.c3842017814@nixpkgs.nixlore.dev>
In-Reply-To: <482632@nixpkgs.nixlore.dev>
References: <482632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482632#issuecomment-3842017814
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482632`
Commit: [`cc297fa31e48771ddc69a9de943f6dd51ff730a2`](https://github.com/NixOS/nixpkgs/commit/cc297fa31e48771ddc69a9de943f6dd51ff730a2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cc297fa31e48771ddc69a9de943f6dd51ff730a2..pull/482632/head))
Merge: [`e2e91ac524d4d384cb738726f43fe55a456ff8a1`](https://github.com/NixOS/nixpkgs/commit/e2e91ac524d4d384cb738726f43fe55a456ff8a1)

Logs: https://github.com/gonsolo/nixpkgs-review-gha/actions/runs/21625724986

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist

  :white_check_mark: 16 packages built:

- fritzing
- lctime
- lctime.dist
- libngspice
- ngspice
- python313Packages.kfactory
- python313Packages.kfactory.dist
- python313Packages.klayout
- python313Packages.klayout.dist
- python313Packages.pyspice
- python313Packages.pyspice.dist
- python314Packages.klayout
- python314Packages.klayout.dist
- python314Packages.pyspice
- python314Packages.pyspice.dist
- qucs-s

The gdsfactory failures appear to come from klayout's unusual build system. Since it only happens on x86_64-darwin I would merge anyway. What do you think, @mana-byte, @GaetanLepage, @drupol?
