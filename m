From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] reaction: 2.5.1 -> 2.6.0; nixos/tests/reaction: test plugins
Date: Mon, 26 Oct 2026 14:24:35 +0000
Message-ID: <579176.c6418451795@nixpkgs.nixlore.dev>
In-Reply-To: <579176@nixpkgs.nixlore.dev>
References: <579176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579176#issuecomment-6418451795
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5f60c00`](https://github.com/Defelo/nixpkgs-review-gha/commit/5f60c005cbf4fa124091567bfe7aa21cedc453a6))

Command: `nixpkgs-review pr 579176 -a reaction.passthru.tests`
Commit: [`1a0643d9189d72ef7fc9fcd4390620a8ff60ac4c`](https://github.com/NixOS/nixpkgs/commit/1a0643d9189d72ef7fc9fcd4390620a8ff60ac4c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1a0643d9189d72ef7fc9fcd4390620a8ff60ac4c..pull/579176/head))
Merge: [`dfcc1d9907b90ef1fcd970d4358409cba4771156`](https://github.com/NixOS/nixpkgs/commit/dfcc1d9907b90ef1fcd970d4358409cba4771156)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/40336258179/attempts/1

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 2 packages failed to build:

- reaction.passthru.tests.reaction.basic
- reaction.passthru.tests.reaction.firewall

  :white_check_mark: 6 packages built:

- reaction
- reaction.passthru.tests.reaction-plugin-httpban
- reaction.passthru.tests.reaction-plugin-ipset
- reaction.passthru.tests.reaction-plugin-nftables
- reaction.passthru.tests.reaction-plugin-virtual
- reaction.passthru.tests.reaction.plugins

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 2 packages failed to build:

- reaction.passthru.tests.reaction.basic
- reaction.passthru.tests.reaction.firewall

  :white_check_mark: 6 packages built:

- reaction
- reaction.passthru.tests.reaction-plugin-httpban
- reaction.passthru.tests.reaction-plugin-ipset
- reaction.passthru.tests.reaction-plugin-nftables
- reaction.passthru.tests.reaction-plugin-virtual
- reaction.passthru.tests.reaction.plugins
