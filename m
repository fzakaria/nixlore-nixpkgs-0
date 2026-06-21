From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] reaction: 2.4.1 -> 2.5.1
Date: Sun, 21 Jun 2026 10:05:21 +0000
Message-ID: <533857.c4761607892@nixpkgs.nixlore.dev>
In-Reply-To: <533857@nixpkgs.nixlore.dev>
References: <533857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533857#issuecomment-4761607892
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5f60c00`](https://github.com/Defelo/nixpkgs-review-gha/commit/5f60c005cbf4fa124091567bfe7aa21cedc453a6))

Command: `nixpkgs-review pr 533857 -a reaction.passthru.tests`
Commit: [`46d3d8cb0af3922270836b17800da38654583e46`](https://github.com/NixOS/nixpkgs/commit/46d3d8cb0af3922270836b17800da38654583e46) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/46d3d8cb0af3922270836b17800da38654583e46..pull/533857/head))
Merge: [`4138bd81de3fe641e8837ed06ae625f86beeb340`](https://github.com/NixOS/nixpkgs/commit/4138bd81de3fe641e8837ed06ae625f86beeb340)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/27900612554/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- reaction
- reaction.passthru.tests.reaction-plugin-ipset
- reaction.passthru.tests.reaction-plugin-nftables
- reaction.passthru.tests.reaction-plugin-virtual
- reaction.passthru.tests.reaction.basic
- reaction.passthru.tests.reaction.firewall
- reaction.passthru.tests.reaction.plugins

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- reaction.passthru.tests.reaction.basic
- reaction.passthru.tests.reaction.firewall
- reaction.passthru.tests.reaction.plugins

  :white_check_mark: 4 packages built:

- reaction
- reaction.passthru.tests.reaction-plugin-ipset
- reaction.passthru.tests.reaction-plugin-nftables
- reaction.passthru.tests.reaction-plugin-virtual
