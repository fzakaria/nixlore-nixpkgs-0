From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: disable tests
Date: Mon, 26 Oct 2026 14:38:28 +0000
Message-ID: <579229.c6418762290@nixpkgs.nixlore.dev>
In-Reply-To: <579229@nixpkgs.nixlore.dev>
References: <579229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579229#issuecomment-6418762290
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`188f101`](https://github.com/Defelo/nixpkgs-review-gha/commit/188f101b7b9390c21142c4e0dca1894707391690))

Command: `nixpkgs-review pr 579229`
Commit: [`2799f22a54439bbbe97e3e2f33eba6cef7a4e780`](https://github.com/NixOS/nixpkgs/commit/2799f22a54439bbbe97e3e2f33eba6cef7a4e780) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2799f22a54439bbbe97e3e2f33eba6cef7a4e780..pull/579229/head))
Merge: [`e6a47fb9f6c5ea73dc1f487fe4d632db81c7b387`](https://github.com/NixOS/nixpkgs/commit/e6a47fb9f6c5ea73dc1f487fe4d632db81c7b387)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/40337294000/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/adv3sjh700jxsp03516rmj514097x8qx-vault-2.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/kba5hanq0xgfmfhw564z1ihk5g9pa669-vault-2.0.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/ics301xpj1mx8ccvk593jfcvi0cx7qq7-vault-2.0.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vault

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vault

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- vault
