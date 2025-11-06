From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Thu, 06 Nov 2025 14:22:23 +0000
Message-ID: <456521.r3428436631@nixpkgs.nixlore.dev>
In-Reply-To: <456521@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#pullrequestreview-3428436631
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably want to set the meta.platforms for panel unless it can run on Darwin.

## `nixpkgs-review` result for [#456521](https://github.com/NixOS/nixpkgs/pull/456521)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456521`
Commit: [`c092c6e553d611036b7d1d50794271de690d8056`](https://github.com/NixOS/nixpkgs/commit/c092c6e553d611036b7d1d50794271de690d8056) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c092c6e553d611036b7d1d50794271de690d8056..pull/456521/head))
Merge: [`a5974fa0e92c0104f136f13dd0f41fa56a748f3a`](https://github.com/NixOS/nixpkgs/commit/a5974fa0e92c0104f136f13dd0f41fa56a748f3a)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/19137887313

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- pterodactyl-panel
- pterodactyl-wings

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- pterodactyl-panel
- pterodactyl-wings

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- pterodactyl-panel

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- pterodactyl-panel
