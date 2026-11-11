From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Syntax errors with a stricter Nix parser
Date: Wed, 11 Nov 2026 06:02:41 +0000
Message-ID: <586573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586573
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are syntax errors with a stricter Nix parser.
They pass with current Nix only to postpone their crashes to runtime

`... + []`
https://github.com/NixOS/nixpkgs/blob/8c9852de0834ee201b5723da4c5fe0bd5bc0afe9/nixos/modules/system/boot/networkd.nix#L560
https://github.com/NixOS/nixpkgs/blob/8c9852de0834ee201b5723da4c5fe0bd5bc0afe9/nixos/modules/system/boot/networkd.nix#L588

`"string".d`
https://github.com/NixOS/nixpkgs/blob/8c9852de0834ee201b5723da4c5fe0bd5bc0afe9/nixos/modules/services/misc/errbot.nix#L100

`(lambda: ...).meta`
https://github.com/NixOS/nixpkgs/blob/8c9852de0834ee201b5723da4c5fe0bd5bc0afe9/pkgs/stdenv/generic/remediations.nix#L45-L62

---
GitHub: https://github.com/NixOS/nixpkgs/issues/586573
