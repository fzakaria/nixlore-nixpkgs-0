From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] reaction: 2.5.1 -> 2.6.0; nixos/tests/reaction: test plugins
Date: Mon, 19 Oct 2026 12:27:21 +0000
Message-ID: <575873.c6267192034@nixpkgs.nixlore.dev>
In-Reply-To: <575873@nixpkgs.nixlore.dev>
References: <575873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575873#issuecomment-6267192034
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5f60c00`](https://github.com/Defelo/nixpkgs-review-gha/commit/5f60c005cbf4fa124091567bfe7aa21cedc453a6))

Command: `nixpkgs-review pr 575873 -a reaction.passthru.tests`
Commit: [`709ff06a033c7107892d1871d5d6c8197f17b54d`](https://github.com/NixOS/nixpkgs/commit/709ff06a033c7107892d1871d5d6c8197f17b54d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/709ff06a033c7107892d1871d5d6c8197f17b54d..pull/575873/head))
Merge: [`9fd7f4a5bc0803da98057f269a20572f0ab7b97f`](https://github.com/NixOS/nixpkgs/commit/9fd7f4a5bc0803da98057f269a20572f0ab7b97f)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/39249635699/attempts/1

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 8 packages built:

- reaction
- reaction.passthru.tests.reaction-plugin-httpban
- reaction.passthru.tests.reaction-plugin-ipset
- reaction.passthru.tests.reaction-plugin-nftables
- reaction.passthru.tests.reaction-plugin-virtual
- reaction.passthru.tests.reaction.basic
- reaction.passthru.tests.reaction.firewall
- reaction.passthru.tests.reaction.plugins

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- reaction.passthru.tests.reaction.basic

  :white_check_mark: 7 packages built:

- reaction
- reaction.passthru.tests.reaction-plugin-httpban
- reaction.passthru.tests.reaction-plugin-ipset
- reaction.passthru.tests.reaction-plugin-nftables
- reaction.passthru.tests.reaction-plugin-virtual
- reaction.passthru.tests.reaction.firewall
- reaction.passthru.tests.reaction.plugins
