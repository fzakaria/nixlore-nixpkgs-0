From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: 0.5.0 -> 0.6.0
Date: Sat, 12 Sep 2026 02:08:16 +0000
Message-ID: <562427.c5642760881@nixpkgs.nixlore.dev>
In-Reply-To: <562427@nixpkgs.nixlore.dev>
References: <562427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562427#issuecomment-5642760881
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`07e0eb6`](https://github.com/Defelo/nixpkgs-review-gha/commit/07e0eb6c90413a67075ba425b609066fb7c5cc55))

Command: `nixpkgs-review pr 562427`
Commit: [`1bb8d2aef0d41113929566a7f79d9b5ad87cad63`](https://github.com/NixOS/nixpkgs/commit/1bb8d2aef0d41113929566a7f79d9b5ad87cad63) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1bb8d2aef0d41113929566a7f79d9b5ad87cad63..pull/562427/head))
Merge: [`3e8c2328a1f1d2e7424d5eca2512555dc3566b39`](https://github.com/NixOS/nixpkgs/commit/3e8c2328a1f1d2e7424d5eca2512555dc3566b39)

Logs: https://github.com/jchw-forks/nixpkgs-review-gha/actions/runs/34665810211/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-jchw.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-jchw.cachix.org-1:byUGMejZX29xJwAi/bE1KTC0CQs6QVGAMb4g/kFGsYk=
  ' \
  /nix/store/yhhr5f5dq5dxbvxsqh0bl0w52paly0si-ruffle-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-jchw.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-jchw.cachix.org-1:byUGMejZX29xJwAi/bE1KTC0CQs6QVGAMb4g/kFGsYk=
  ' \
  /nix/store/wnvw7vimrwz68cvzb66q3ygpjz35q2qi-ruffle-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-jchw.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-jchw.cachix.org-1:byUGMejZX29xJwAi/bE1KTC0CQs6QVGAMb4g/kFGsYk=
  ' \
  /nix/store/yj8nyd6awcsk7hbxs6g7nfnpcvk9q0mf-ruffle-0.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ruffle

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ruffle

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ruffle
