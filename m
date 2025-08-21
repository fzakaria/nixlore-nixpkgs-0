From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hyfetch: 1.99.0 -> 2.0.1, add versionCheckHook, add updateScript, adopt
Date: Thu, 21 Aug 2025 18:49:13 +0000
Message-ID: <435632.c3211719922@nixpkgs.nixlore.dev>
In-Reply-To: <435632@nixpkgs.nixlore.dev>
References: <435632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435632#issuecomment-3211719922
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 435632`
Commit: [`0f28a76b76250129b7528745cfa43ec6c1def6b5`](https://github.com/NixOS/nixpkgs/commit/0f28a76b76250129b7528745cfa43ec6c1def6b5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0f28a76b76250129b7528745cfa43ec6c1def6b5..pull/435632/head))
Merge: [`2222ed918b4460f692d5a2589be310c2cf1abc7e`](https://github.com/NixOS/nixpkgs/commit/2222ed918b4460f692d5a2589be310c2cf1abc7e)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17135831609

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-435632-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ckpwipiw383ggy765irqsc6vszfzkd0q-hyfetch-2.0.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-435632-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/i716nbrfwbzs6cz2g7xcnbqfr795qmlq-hyfetch-2.0.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-435632-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bc4yxlind4iwsa8rzc2b21zxzbl0wj2b-hyfetch-2.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hyfetch

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hyfetch

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hyfetch

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hyfetch
