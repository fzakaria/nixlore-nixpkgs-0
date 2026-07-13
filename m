From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] hmcl: 3.15.2 -> 3.15.3
Date: Mon, 13 Jul 2026 12:51:09 +0000
Message-ID: <541433.c4958128466@nixpkgs.nixlore.dev>
In-Reply-To: <541433@nixpkgs.nixlore.dev>
References: <541433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541433#issuecomment-4958128466
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 541433`
Commit: [`c3ac4c7e539fd61fcb3ba4966bc8e09721348739`](https://github.com/NixOS/nixpkgs/commit/c3ac4c7e539fd61fcb3ba4966bc8e09721348739) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c3ac4c7e539fd61fcb3ba4966bc8e09721348739..pull/541433/head))
Merge: [`e63a9c998a6bb567b9547deeaf540cf05374642f`](https://github.com/NixOS/nixpkgs/commit/e63a9c998a6bb567b9547deeaf540cf05374642f)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/29251134056/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/z1dwlbhx0ppw4ya1rdv7rjk516vja8bn-hmcl-3.15.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/hk9lp7rcmgnv0i5y9g1vs1h6ynlmf7w0-hmcl-3.15.3
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/fh533b4phj2p6z6xqhiajlrqxhzq2wir-hmcl-3.15.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/vymwzbzb3cg13qspvnar09644hzjn7bf-hmcl-3.15.3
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
