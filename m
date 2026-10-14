From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: 2.69.0 -> 2.70.0
Date: Wed, 14 Oct 2026 23:32:53 +0000
Message-ID: <574114.c6180811385@nixpkgs.nixlore.dev>
In-Reply-To: <574114@nixpkgs.nixlore.dev>
References: <574114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574114#issuecomment-6180811385
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`1129053`](https://github.com/Defelo/nixpkgs-review-gha/commit/1129053b1712ed802ec4fb70e373225e5436b060))

Command: `nixpkgs-review pr 574114 --tests`
Commit: [`1f977fe3b85175d3654c61212cf0f297438b2341`](https://github.com/NixOS/nixpkgs/commit/1f977fe3b85175d3654c61212cf0f297438b2341) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f977fe3b85175d3654c61212cf0f297438b2341..pull/574114/head))
Merge: [`68c7801a5c4ce9a1410c02641838c2cd5ea706a6`](https://github.com/NixOS/nixpkgs/commit/68c7801a5c4ce9a1410c02641838c2cd5ea706a6)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/38654130924/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/11b8y5dngbda4prwjn5hwgkbf8am4np5-fetch-2.3.0 \
  /nix/store/m4z4v2jvljk07g4m6d5py6p9kwd6h27g-fastfetch-unwrapped-2.70.0 \
  /nix/store/7xr7hr6hpwwfbc5y2b00zjvvsdhva20r-fastfetch-2.70.0 \
  /nix/store/132q15ai7sivsf450z02f4xix7ldp32f-fastfetch-unwrapped-2.70.0-man \
  /nix/store/132q15ai7sivsf450z02f4xix7ldp32f-fastfetch-unwrapped-2.70.0-man \
  /nix/store/j6wyv98q1iad7ql678i55wdslcx1xb8i-durdraw-0.30.1 \
  /nix/store/91a04pr7qf23s0f4w8qrdsvzgvjgfvj6-durdraw-0.30.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/j756wyas0kzy2sly75n2kwdx3ahqwbsi-fastfetch-unwrapped-2.70.0 \
  /nix/store/dmgbxik9gd96r7gbszw955s6k8siqrs1-fetch-2.3.0 \
  /nix/store/2wg71q39f11kpznbzazi09vlr1a9z8ay-fastfetch-unwrapped-2.70.0-man \
  /nix/store/xkdkvzcs0alzch6dgjfwpak2gkz4hcf4-durdraw-0.30.1 \
  /nix/store/bg9bdmy5agnh6ydv2kqb1ygz6fpbfayd-fastfetch-2.70.0 \
  /nix/store/2wg71q39f11kpznbzazi09vlr1a9z8ay-fastfetch-unwrapped-2.70.0-man \
  /nix/store/2fpqr1inkmff293069fmkcs8ff4b402g-durdraw-0.30.1-dist
```
---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- fastfetch-unwrapped
- fastfetch
- fetch
- durdraw

---
### `aarch64-linux`
:white_check_mark: 4 packages built:

- fastfetch-unwrapped
- fastfetch
- fetch
- durdraw

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 4 packages failed to build:

- durdraw
- fastfetch
- fastfetch-unwrapped
- fetch
