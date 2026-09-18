From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-26.05] nuclei: 3.8.0 -> 3.11.1
Date: Fri, 18 Sep 2026 10:18:59 +0000
Message-ID: <564536.c5728616305@nixpkgs.nixlore.dev>
In-Reply-To: <564536@nixpkgs.nixlore.dev>
References: <564536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564536#issuecomment-5728616305
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`00a1ae2`](https://github.com/Defelo/nixpkgs-review-gha/commit/00a1ae218166f61cbae1a21295bc11f602d8c7c3))

Command: `nixpkgs-review pr 564536`
Commit: [`7b85c3d3e31f636e196b9b5813f931332d5a4cc1`](https://github.com/NixOS/nixpkgs/commit/7b85c3d3e31f636e196b9b5813f931332d5a4cc1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b85c3d3e31f636e196b9b5813f931332d5a4cc1..pull/564536/head))
Merge: [`4f259c1d3659cc5685533144ed9271dcbf2a3f69`](https://github.com/NixOS/nixpkgs/commit/4f259c1d3659cc5685533144ed9271dcbf2a3f69)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/35332972168/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/jnwr4djb27bjzyzci0zx7y2q647v8i4s-nuclei-3.11.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/66az1y7607lvaa9l4imjw5d620kv047n-nuclei-3.11.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/39z057478bj4sjm4r80fs8cbm9a3al2j-nuclei-3.11.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/qykhdchxcp4gd56r3lqsp2axprm18gw1-nuclei-3.11.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nuclei

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nuclei

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- nuclei

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- nuclei
