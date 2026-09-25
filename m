From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] rauthy: 0.36.2 -> 0.37.1
Date: Fri, 25 Sep 2026 09:02:04 +0000
Message-ID: <562580.c5829763750@nixpkgs.nixlore.dev>
In-Reply-To: <562580@nixpkgs.nixlore.dev>
References: <562580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562580#issuecomment-5829763750
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 562580`
Commit: [`edaa0003d75fe1c447eb727c4228a6a93ebbcaf6`](https://github.com/NixOS/nixpkgs/commit/edaa0003d75fe1c447eb727c4228a6a93ebbcaf6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/edaa0003d75fe1c447eb727c4228a6a93ebbcaf6..pull/562580/head))
Merge: [`3ba6d8ac8491cc8079cdabe6b28fcba111639273`](https://github.com/NixOS/nixpkgs/commit/3ba6d8ac8491cc8079cdabe6b28fcba111639273)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/36113601945

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-562580-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/90xpvvzfayawhscmvfz9r0052zj7gflq-rauthy-0-unstable-2026-09-14
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-562580-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/shryz2c6ss6cvjb80zdf24a6qdgc7qi6-rauthy-0-unstable-2026-09-14
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-562580-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/wci5wky7m2gbbm34pmhcnfbfysdg8x6v-rauthy-0-unstable-2026-09-14
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rauthy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rauthy

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rauthy
