From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetchMinimal: 2.54.0 -> 2.55.0
Date: Tue, 11 Nov 2025 19:45:55 +0000
Message-ID: <460675.c3518509274@nixpkgs.nixlore.dev>
In-Reply-To: <460675@nixpkgs.nixlore.dev>
References: <460675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460675#issuecomment-3518509274
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460675`
Commit: [`6bfb7ad43085df42ba81614276dddec1c7ac3394`](https://github.com/NixOS/nixpkgs/commit/6bfb7ad43085df42ba81614276dddec1c7ac3394) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6bfb7ad43085df42ba81614276dddec1c7ac3394..pull/460675/head))
Merge: [`56906cae0b3ea601eb83cacd154bac6ad7f493d5`](https://github.com/NixOS/nixpkgs/commit/56906cae0b3ea601eb83cacd154bac6ad7f493d5)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19276366553

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-460675-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2wbk39i9cb0zkamq66h7ljw8amcsgpa5-fastfetch-2.55.0 \
  /nix/store/wy2lzvfv8v3rvjdswc7zdbxpj7vdbzxi-fastfetch-2.55.0-man \
  /nix/store/yl1z1v21cn8f6hnbs9mghykl2rvirak9-fastfetch-2.55.0 \
  /nix/store/yxn1bw9j8xx37zflfcid0my41d2518w2-fastfetch-2.55.0-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-460675-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lsmrisxsqf4csm09iy5xw1ygi93zixbb-fastfetch-2.55.0 \
  /nix/store/0am17g1dqjw4k5pnnyzacm63k7digh7j-fastfetch-2.55.0-man \
  /nix/store/knryzxmkr7r9zabvzj1wnpgqwral2rjr-fastfetch-2.55.0 \
  /nix/store/fv11ps08aiv782blizv1qkb5lg9hykqb-fastfetch-2.55.0-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-460675-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/x8jffbj2qi2k3rmqdw4q4psb1cj28zx7-fastfetch-2.55.0 \
  /nix/store/8sc9fsynbgxz866hpmzw2bn1yys9pzss-fastfetch-2.55.0-man \
  /nix/store/n18p0hcpf03dmkd3v8y4immqdjdag68b-fastfetch-2.55.0 \
  /nix/store/jl4ak8lj1al9w2rsjk9asqnpkkacnv3q-fastfetch-2.55.0-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-460675-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/43454lcwd1lsgcp1knl1g2sxnynf0fl6-fastfetch-2.55.0 \
  /nix/store/2asx915va61cfgwf85c7h7mvyjd4qgv1-fastfetch-2.55.0-man \
  /nix/store/fgg7kz87bznhb08kmh4f4l6b09cqqw06-fastfetch-2.55.0 \
  /nix/store/d3j9q7dg8ivjw63sczja7fjpmwmr05p4-fastfetch-2.55.0-man
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man
