From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastfetch: 2.49.0 -> 2.50.1
Date: Fri, 15 Aug 2025 07:38:10 +0000
Message-ID: <433628.c3190853956@nixpkgs.nixlore.dev>
In-Reply-To: <433628@nixpkgs.nixlore.dev>
References: <433628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433628#issuecomment-3190853956
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433628`
Commit: [`8c8ab1a7879c17edaead2e89fc418edad15418a9`](https://github.com/NixOS/nixpkgs/commit/8c8ab1a7879c17edaead2e89fc418edad15418a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8c8ab1a7879c17edaead2e89fc418edad15418a9..pull/433628/head))
Merge: [`95e488d0ca8df917321a407112f7ef31484068f7`](https://github.com/NixOS/nixpkgs/commit/95e488d0ca8df917321a407112f7ef31484068f7)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16985300699

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433628-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ypb4im96j5j41mmrdda62n3i6vacfcn6-fastfetch-2.50.1 \
  /nix/store/8446yr7zba67ghp40wczf5f740n407cq-fastfetch-2.50.1-man \
  /nix/store/hwb5aid7j6s6y8x0nd81dcf4yqil910j-fastfetch-2.50.1 \
  /nix/store/w278xivf4wbc9kirm9wd13hkp8g4458f-fastfetch-2.50.1-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433628-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c8yamsm9va1f31mz0wfcnznhasdg1nm5-fastfetch-2.50.1 \
  /nix/store/d7f0zmhmz787s0vsx7cpclg3hmfsn30x-fastfetch-2.50.1-man \
  /nix/store/vyyy22lffxld10jlc11ds7i9vc1jqrn6-fastfetch-2.50.1 \
  /nix/store/0xyni38s8v4j6mqpc2lgh8jv75ayskb5-fastfetch-2.50.1-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-433628-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5nfi584l8bxf6nrqygvsmz4139sx26a1-fastfetch-2.50.1 \
  /nix/store/r6762yavkb4r01r1c31ajg1502y8krby-fastfetch-2.50.1-man \
  /nix/store/qjyi7x1aqxhdwl3rvdpf69c9b0l7rqlj-fastfetch-2.50.1 \
  /nix/store/989lsq07ik7blgm0pzgsn88n5d3w1zi8-fastfetch-2.50.1-man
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
