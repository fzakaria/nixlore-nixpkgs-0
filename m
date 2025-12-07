From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] ifstate: 2.2.2 -> 2.2.3
Date: Sun, 07 Dec 2025 14:47:56 +0000
Message-ID: <468692.c3622273155@nixpkgs.nixlore.dev>
In-Reply-To: <468692@nixpkgs.nixlore.dev>
References: <468692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468692#issuecomment-3622273155
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468692  -p nixosTests.ifstate`
Commit: [`3c990207bbca84de559418da0dd76613a6505d97`](https://github.com/NixOS/nixpkgs/commit/3c990207bbca84de559418da0dd76613a6505d97) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3c990207bbca84de559418da0dd76613a6505d97..pull/468692/head))
Merge: [`2bdd5ee7f0b7d46214002454cfc9597eec032a22`](https://github.com/NixOS/nixpkgs/commit/2bdd5ee7f0b7d46214002454cfc9597eec032a22)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20005802302

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468692-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1gvfbkjzbz7bj27l2zxbx1fl9gbnqjy1-vm-test-run-ifstate-initrd-partial-broken-config \
  /nix/store/0hn2wybr3s5ahb5cal0sa96p4gia8zcm-vm-test-run-ifstate-initrd-wireguard \
  /nix/store/21p6ngmf10byq18y120hdsbsf3brlqh7-vm-test-run-ifstate-initrd \
  /nix/store/xzv4rl3r87sicbnix0a4my0w7hp6jrg6-vm-test-run-ifstate-partial-broken-config \
  /nix/store/imhlfqcg6vy7n9qbgwgambhfbf4x1f9h-vm-test-run-ifstate-ping \
  /nix/store/zdl7slnfzpripvw6pzp9c8d56v7kqqa1-vm-test-run-ifstate-wireguard
```
---
### `x86_64-linux`

  :white_check_mark: 6 tests built:

- nixosTests.ifstate.initrd
- nixosTests.ifstate.initrd-partial-broken-config
- nixosTests.ifstate.initrd-wireguard
- nixosTests.ifstate.partial-broken-config
- nixosTests.ifstate.ping
- nixosTests.ifstate.wireguard
