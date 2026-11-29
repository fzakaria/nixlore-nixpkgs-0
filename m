From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: 4.5.1 -> 4.5.2
Date: Sun, 29 Nov 2026 00:22:53 +0000
Message-ID: <594762.c7248072666@nixpkgs.nixlore.dev>
In-Reply-To: <594762@nixpkgs.nixlore.dev>
References: <594762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594762#issuecomment-7248072666
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 594762`
Commit: [`c1743ddb480f47f8e330815a94fe9a29b0e0f1e1`](https://github.com/NixOS/nixpkgs/commit/c1743ddb480f47f8e330815a94fe9a29b0e0f1e1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c1743ddb480f47f8e330815a94fe9a29b0e0f1e1..pull/594762/head))
Merge: [`065af47c5b399af508e80469c0981a6b02726465`](https://github.com/NixOS/nixpkgs/commit/065af47c5b399af508e80469c0981a6b02726465)

Triggered by @gepbird (29818440)
Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/46205095380/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/gdlg39psnvslnygv1n6w9hbcq39pp4rp-nh-4.5.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/b90yfz3j8id2qcmx10ndq0js80ayk3cy-nh-4.5.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/1g4770j3831izcl1i4ffmi7x3av5yacz-nh-4.5.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- nh

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- nh

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- nh
