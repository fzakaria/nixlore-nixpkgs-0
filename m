From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] reaction: 2.5.1 -> 2.6.0; nixos/tests/reaction: test plugins
Date: Tue, 20 Oct 2026 08:44:17 +0000
Message-ID: <575873.c6287066487@nixpkgs.nixlore.dev>
In-Reply-To: <575873@nixpkgs.nixlore.dev>
References: <575873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575873#issuecomment-6287066487
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5f60c00`](https://github.com/Defelo/nixpkgs-review-gha/commit/5f60c005cbf4fa124091567bfe7aa21cedc453a6))

Command: `nixpkgs-review pr 575873 -a reaction.passthru.tests`
Commit: [`aebb0ee8c19b7e579f59d128a21faea2975a35b3`](https://github.com/NixOS/nixpkgs/commit/aebb0ee8c19b7e579f59d128a21faea2975a35b3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aebb0ee8c19b7e579f59d128a21faea2975a35b3..pull/575873/head))
Merge: [`fd754a67952eda26337a47521f4252786cda2010`](https://github.com/NixOS/nixpkgs/commit/fd754a67952eda26337a47521f4252786cda2010)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/39393141297/attempts/1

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

- reaction.passthru.tests.reaction.plugins

  :white_check_mark: 7 packages built:

- reaction
- reaction.passthru.tests.reaction-plugin-httpban
- reaction.passthru.tests.reaction-plugin-ipset
- reaction.passthru.tests.reaction-plugin-nftables
- reaction.passthru.tests.reaction-plugin-virtual
- reaction.passthru.tests.reaction.basic
- reaction.passthru.tests.reaction.firewall
