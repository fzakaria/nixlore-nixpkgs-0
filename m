From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beszel: fix Darwin build
Date: Wed, 20 May 2026 00:54:01 +0000
Message-ID: <522076.c4493529003@nixpkgs.nixlore.dev>
In-Reply-To: <522076@nixpkgs.nixlore.dev>
References: <522076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522076#issuecomment-4493529003
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522076`
Commit: [`f0ccb4fb4fa74e7d51db06ce9aa0c2169cbde9d9`](https://github.com/NixOS/nixpkgs/commit/f0ccb4fb4fa74e7d51db06ce9aa0c2169cbde9d9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f0ccb4fb4fa74e7d51db06ce9aa0c2169cbde9d9..pull/522076/head))
Merge: [`61c48844a4651f06b48b549114c94680ccb5d2bc`](https://github.com/NixOS/nixpkgs/commit/61c48844a4651f06b48b549114c94680ccb5d2bc)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/26134133181

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522076-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6vrzf06vvanzcpzx49898174kxmr1xyn-beszel-0.18.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522076-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/56sqqsck3gbk1p05rxx7vvz520zi9px9-beszel-0.18.7
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522076-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/w754ddfh4x0wim6z3nsxccd3n8jr6dwz-beszel-0.18.7
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522076-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/yjxw3b0n3zspi98g7w2kq6z12bk0h684-beszel-0.18.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- beszel

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- beszel

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- beszel

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- beszel
