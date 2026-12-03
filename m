From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: 3.17.2 -> 3.17.3
Date: Thu, 03 Dec 2026 01:31:02 +0000
Message-ID: <596859.c7364430146@nixpkgs.nixlore.dev>
In-Reply-To: <596859@nixpkgs.nixlore.dev>
References: <596859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596859#issuecomment-7364430146
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 596859`
Commit: [`85d3d08091edb41bf6189d26935379921a9c2092`](https://github.com/NixOS/nixpkgs/commit/85d3d08091edb41bf6189d26935379921a9c2092) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/85d3d08091edb41bf6189d26935379921a9c2092..pull/596859/head))
Merge: [`82558b37c57a249939d52f05a6f56fae6ad0e293`](https://github.com/NixOS/nixpkgs/commit/82558b37c57a249939d52f05a6f56fae6ad0e293)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/47000790959/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/ls8pb4wwy99c5m9w6p3yvd9sr5qr7xr4-hmcl-3.17.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/ypgpm6kgn9v9p4d2b4nzlriii6y0xbvi-hmcl-3.17.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/r2h5i8nl692d2gy1bn1ql1kr4kpbngix-hmcl-3.17.3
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
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- hmcl
