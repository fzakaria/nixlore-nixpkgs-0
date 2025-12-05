From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetchMinimal: 2.55.1 -> 2.56.0
Date: Fri, 05 Dec 2025 19:43:47 +0000
Message-ID: <468202.c3618333172@nixpkgs.nixlore.dev>
In-Reply-To: <468202@nixpkgs.nixlore.dev>
References: <468202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468202#issuecomment-3618333172
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468202`
Commit: [`c93deb7ad85c05c4973d72ef0378f45fa5bd76d3`](https://github.com/NixOS/nixpkgs/commit/c93deb7ad85c05c4973d72ef0378f45fa5bd76d3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c93deb7ad85c05c4973d72ef0378f45fa5bd76d3..pull/468202/head))
Merge: [`3d4a856c6639886bf5efa94b97e0fb4e411a7bcf`](https://github.com/NixOS/nixpkgs/commit/3d4a856c6639886bf5efa94b97e0fb4e411a7bcf)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19973875098

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468202-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wk57zmnv10j40sqw8nrdpybfcqyl3zq8-fastfetch-2.56.0 \
  /nix/store/7rjy654kq0mkas2329r769fxrnynji0s-fastfetch-2.56.0-man \
  /nix/store/v209ramrpvy6mgr31fmk12nq16yw4q9a-fastfetch-2.56.0 \
  /nix/store/09xdrfq2rgphbd7wlf4ybm3frymbzp0l-fastfetch-2.56.0-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468202-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1q8ysck2jhm0cp8mf61ivhwgfsi1pdpg-fastfetch-2.56.0 \
  /nix/store/pdvzvz0arw4glisiin97l2prh7wc89r8-fastfetch-2.56.0-man \
  /nix/store/j6kpjsbn1i6rv83994gh5nwn5mcvn5hv-fastfetch-2.56.0 \
  /nix/store/izrm39llpxrbrp51rvbjvhgy0ksykbqs-fastfetch-2.56.0-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468202-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2lkvzihxbr3rn25gijfj1g7m6vi7n8p9-fastfetch-2.56.0 \
  /nix/store/g3cs3zphh4sq9p858sgq6iz2nwwvlbnf-fastfetch-2.56.0-man \
  /nix/store/83ic16410d43524xwx03nv91dpwzx35c-fastfetch-2.56.0 \
  /nix/store/w4h6nva2drb7z7wn74557dqid0q6mn6j-fastfetch-2.56.0-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468202-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lff9if3xzpw60pi9pr1khdq96dy9v1gf-fastfetch-2.56.0 \
  /nix/store/mz0n6jc3b7piark7jmb72fyb80ayinqv-fastfetch-2.56.0-man \
  /nix/store/h4a7vvkxk7djf04i6gqzb2nbr33arhsk-fastfetch-2.56.0 \
  /nix/store/lfcrdqa6644159f5fpd59qk902aamyar-fastfetch-2.56.0-man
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
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man
