From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: 3.15.1 -> 3.15.2
Date: Fri, 26 Jun 2026 02:37:24 +0000
Message-ID: <535354.c4805910742@nixpkgs.nixlore.dev>
In-Reply-To: <535354@nixpkgs.nixlore.dev>
References: <535354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535354#issuecomment-4805910742
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 535354`
Commit: [`2e44e86fdb57e4b1702e7693cf56c6d6503a68d1`](https://github.com/NixOS/nixpkgs/commit/2e44e86fdb57e4b1702e7693cf56c6d6503a68d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2e44e86fdb57e4b1702e7693cf56c6d6503a68d1..pull/535354/head))
Merge: [`b47a621a628a157f23b2ceb604766bbb590ed77a`](https://github.com/NixOS/nixpkgs/commit/b47a621a628a157f23b2ceb604766bbb590ed77a)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/28212763307/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/bs8kym3phvgw316l2kbbs6vaiabm3955-hmcl-3.15.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/k7x6p87i6hcrvb4jaxf6ar00l4iakbb6-hmcl-3.15.2
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/glajqr9bpqz84sr49z91pkkhwdbfjw2v-hmcl-3.15.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/5yhdw0na2kfgsvlvw174n24wmdkxn7xj-hmcl-3.15.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hmcl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hmcl

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- hmcl

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- hmcl
