From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] amazon-q-cli: 1.18.1 -> 1.19.4
Date: Fri, 14 Nov 2025 14:41:24 +0000
Message-ID: <461503.c3533103781@nixpkgs.nixlore.dev>
In-Reply-To: <461503@nixpkgs.nixlore.dev>
References: <461503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461503#issuecomment-3533103781
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461503`
Commit: [`263f1e3f4dc910c39437fffef11ea5f281b1743f`](https://github.com/NixOS/nixpkgs/commit/263f1e3f4dc910c39437fffef11ea5f281b1743f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/263f1e3f4dc910c39437fffef11ea5f281b1743f..pull/461503/head))
Merge: [`5168f43efa04ff4f08b92d77a8471b0cd3dd3ce5`](https://github.com/NixOS/nixpkgs/commit/5168f43efa04ff4f08b92d77a8471b0cd3dd3ce5)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19366406639

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461503-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/27appdygf1g430xqh45yyir3fn08ndm4-amazon-q-cli-1.19.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461503-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/78p31fm08dq5p18z73d3pjbzmp1cnqax-amazon-q-cli-1.19.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-461503-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/f29hn6m96azdg0my5a2f75xqz1r56sbc-amazon-q-cli-1.19.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-461503-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8aqnzwxcdjbrqxsxdacjm0rs1dxa3vr7-amazon-q-cli-1.19.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- amazon-q-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- amazon-q-cli

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- amazon-q-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- amazon-q-cli
