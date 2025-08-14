From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastfetch: 2.49.0 -> 2.50.1
Date: Thu, 14 Aug 2025 11:12:36 +0000
Message-ID: <433628.c3188071269@nixpkgs.nixlore.dev>
In-Reply-To: <433628@nixpkgs.nixlore.dev>
References: <433628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433628#issuecomment-3188071269
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433628`
Commit: [`adc6ebb6e4a6ebdafe56cb152d75b6f93d09c559`](https://github.com/NixOS/nixpkgs/commit/adc6ebb6e4a6ebdafe56cb152d75b6f93d09c559) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/adc6ebb6e4a6ebdafe56cb152d75b6f93d09c559..pull/433628/head))
Merge: [`21e54e9fcc0ee36c478b652890a16dec07046f8f`](https://github.com/NixOS/nixpkgs/commit/21e54e9fcc0ee36c478b652890a16dec07046f8f)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16963319885

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433628-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pxivijhqxgj1wfd2b2ac2h8zcylm4v2f-fastfetch-2.50.0 \
  /nix/store/09v5fp2zks7p4ng9w47nx69gxamnlb9k-fastfetch-2.50.0-man \
  /nix/store/9b3i7c4bzdarn25blvkm09i99a3xkaps-fastfetch-2.50.0 \
  /nix/store/cdkf21rp9cr1arbf9i6i3nr6hk30a7h0-fastfetch-2.50.0-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433628-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wcf8i1wvbcxig0xha58f5ks62g8xvkax-fastfetch-2.50.0 \
  /nix/store/b4r99p3icr334ghr2pszd5hsdkvi725l-fastfetch-2.50.0-man \
  /nix/store/l1jlmymfgmm0yaj5h2br1qqgc148a158-fastfetch-2.50.0 \
  /nix/store/zq2hy8li9d159zr1ckzhys09vdp8973w-fastfetch-2.50.0-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-433628-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qnmm5srx7f5qk7yl6y1j6fbxv2m0b5va-fastfetch-2.50.0 \
  /nix/store/wza10474qsndbcyzwq3l3n93igyyd5bn-fastfetch-2.50.0-man \
  /nix/store/3sflw56ghqfq68wpxcqypn7frrdf0dfg-fastfetch-2.50.0 \
  /nix/store/fh4p0v2yx3kj51fxi38ncw7ax0la6bph-fastfetch-2.50.0-man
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
