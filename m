From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.codecarbon: 3.2.7 -> 3.2.8
Date: Mon, 15 Jun 2026 05:57:05 +0000
Message-ID: <531873.c4704985476@nixpkgs.nixlore.dev>
In-Reply-To: <531873@nixpkgs.nixlore.dev>
References: <531873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531873#issuecomment-4704985476
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531873`
Commit: [`71859186f2d55f21bcef4eb9b147480180a90515`](https://github.com/NixOS/nixpkgs/commit/71859186f2d55f21bcef4eb9b147480180a90515) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/71859186f2d55f21bcef4eb9b147480180a90515..pull/531873/head))
Merge: [`8bdb66134199ab722cd590badc339c942f7be683`](https://github.com/NixOS/nixpkgs/commit/8bdb66134199ab722cd590badc339c942f7be683)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27526790813/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/dnqagcsa6gj2h4qkwa1wpr7jn7q9h015-python3.13-codecarbon-3.2.8-dist \
  /nix/store/zvvcfn22hgfjilbvi02qrs9jc1a5ayq5-python3.13-codecarbon-3.2.8 \
  /nix/store/lyld7n9r6f2lm5ghrf16ak7sahh3qb4i-python3.14-pytorch-bench-0-unstable-2025-05-05-dist \
  /nix/store/bbc2z7sg15dvz935vxvxf5pm8hx5f1qi-python3.13-pytorch-bench-0-unstable-2025-05-05-dist \
  /nix/store/0rjvrs4h9v8cnqdr1vc98fq7bib97hr3-python3.14-codecarbon-3.2.8 \
  /nix/store/hfqzbd0jf1fdvqg7prcy0xl3sq111vmq-python3.14-codecarbon-3.2.8-dist \
  /nix/store/fjnadmp7sc3xsyl69189s1y67av8vmym-python3.13-pytorch-bench-0-unstable-2025-05-05 \
  /nix/store/8x0azhfdmg05hbqhwy348w0ii2pvbn53-python3.14-pytorch-bench-0-unstable-2025-05-05
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/kqz4d6kh0y150aiii3cyhwhvrbr7546d-python3.14-pytorch-bench-0-unstable-2025-05-05 \
  /nix/store/h5mf7m668w2hyw52x72c45rnnrsjg46j-python3.14-pytorch-bench-0-unstable-2025-05-05-dist \
  /nix/store/i5hmaf06z8d94k9kjns3c51kgkgfqxb5-python3.13-pytorch-bench-0-unstable-2025-05-05 \
  /nix/store/3kjqg263sxy2z7pxk9r3igkv8krax6ji-python3.13-codecarbon-3.2.8 \
  /nix/store/ryx2w7f5fgp1kx3zhrhn9i3asnk9pbgd-python3.13-codecarbon-3.2.8-dist \
  /nix/store/b7f57j4xv6hvpjy7llvjaf7m8bnc3jlr-python3.14-codecarbon-3.2.8 \
  /nix/store/da8gi7vr9jh5s3snw6zh7m4mg4jag5sj-python3.13-pytorch-bench-0-unstable-2025-05-05-dist \
  /nix/store/l90z9djy5jscdr8cgpwq567nmmkhrf48-python3.14-codecarbon-3.2.8-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/xizr3pgg2z2cb71jkkm0zmg0cbqs2a2r-python3.13-pytorch-bench-0-unstable-2025-05-05 \
  /nix/store/ygfdnvx73bnhc7z449gqqgqfk93gs3bk-python3.14-pytorch-bench-0-unstable-2025-05-05 \
  /nix/store/1g0f9s3g5g0wl7nm85xwidnkpg6wxz18-python3.14-codecarbon-3.2.8 \
  /nix/store/l3xdzlm8z78bxr73lzqd4d66wyqm0z6h-python3.13-codecarbon-3.2.8-dist \
  /nix/store/wzp07dl9ikngimcawp1inxzv3zv9z7gr-python3.14-codecarbon-3.2.8-dist \
  /nix/store/808i9fayp1dmmv56mml69hwi0w45sj76-python3.14-pytorch-bench-0-unstable-2025-05-05-dist \
  /nix/store/njrpnr5yq2x528n31ha4b5yv0ga2d54z-python3.13-pytorch-bench-0-unstable-2025-05-05-dist \
  /nix/store/fk0s68inbx69hx8nsmdn3f1migskid58-python3.13-codecarbon-3.2.8
```
---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- python313Packages.codecarbon
- python313Packages.pytorch-bench
- python314Packages.codecarbon
- python314Packages.pytorch-bench

---
### `aarch64-linux`
:white_check_mark: 4 packages built:

- python313Packages.codecarbon
- python313Packages.pytorch-bench
- python314Packages.codecarbon
- python314Packages.pytorch-bench

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- python313Packages.codecarbon
- python313Packages.pytorch-bench
- python314Packages.codecarbon
- python314Packages.pytorch-bench
