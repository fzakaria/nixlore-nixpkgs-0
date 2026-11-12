From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Proton VPN: update Linux and Darwin packages
Date: Thu, 12 Nov 2026 10:43:06 +0000
Message-ID: <551532.c6821417523@nixpkgs.nixlore.dev>
In-Reply-To: <551532@nixpkgs.nixlore.dev>
References: <551532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551532#issuecomment-6821417523
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 551532`
Commit: [`a9f6e0d922819f80a0d56e3c07dabf0f1c14f427`](https://github.com/NixOS/nixpkgs/commit/a9f6e0d922819f80a0d56e3c07dabf0f1c14f427) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a9f6e0d922819f80a0d56e3c07dabf0f1c14f427..pull/551532/head))
Merge: [`bcfdc03ee0f699488b5115dbe6d46d858312b201`](https://github.com/NixOS/nixpkgs/commit/bcfdc03ee0f699488b5115dbe6d46d858312b201)

Logs: https://github.com/sheeeng/defelo-nixpkgs-review-gha/actions/runs/43201100808/attempts/1

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 6 packages built:

- python313Packages.proton-vpn-api-core
- python313Packages.proton-vpn-daemon
- python314Packages.proton-vpn-api-core
- python314Packages.proton-vpn-daemon
- proton-vpn-cli
- proton-vpn

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 6 packages built:

- python313Packages.proton-vpn-api-core
- python313Packages.proton-vpn-daemon
- proton-vpn-cli
- python314Packages.proton-vpn-daemon
- python314Packages.proton-vpn-api-core
- proton-vpn

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- proton-vpn
