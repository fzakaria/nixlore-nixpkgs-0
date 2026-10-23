From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpupad: 3.4.1 -> 4.7.0
Date: Fri, 23 Oct 2026 21:55:42 +0000
Message-ID: <555353.c6375529701@nixpkgs.nixlore.dev>
In-Reply-To: <555353@nixpkgs.nixlore.dev>
References: <555353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555353#issuecomment-6375529701
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 555353`
Commit: [`54c41520bedb733627e5b6c96f8afa0ee5cede5c`](https://github.com/NixOS/nixpkgs/commit/54c41520bedb733627e5b6c96f8afa0ee5cede5c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/54c41520bedb733627e5b6c96f8afa0ee5cede5c..pull/555353/head))
Merge: [`794262d991f37214a0bb0710b97b6e78b342f6b6`](https://github.com/NixOS/nixpkgs/commit/794262d991f37214a0bb0710b97b6e78b342f6b6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40029143061/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bc0jkak0lz5p50r8zjsq29b5mxrn67z3-directxtex-may2026 \
  /nix/store/9wvmprzsghzwz2j8syagp5av89gh8g74-spirv-reflect-1.4.363.0 \
  /nix/store/258zs34z7i7l7hin7wxvxdk7qaxsqkh5-gpupad-4.5.1 \
  /nix/store/c43s3im7ba09m75anrk7d131xrvzx9aj-directxmath-jun2026
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qjz4v2d7m2bsqnlcwnwg64z6jdhndg0j-gpupad-4.5.1 \
  /nix/store/bs0pr0ska2jlrmsdcl546wf0f02rq5w2-spirv-reflect-1.4.363.0 \
  /nix/store/7na0l81ib1xp5cclmz8yf5fypj8mhf12-directxmath-jun2026 \
  /nix/store/8xsgn0vw40lyyhviqw4dnyf0gjwjkdp5-directxtex-may2026
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nc5xbp9argg0x6rdn5vhgf3nf2422bjg-directxmath-jun2026 \
  /nix/store/vp8k6snbzxs6cx2aj16g42fd0mrds3q3-spirv-reflect-1.4.363.0 \
  /nix/store/5xk8mvxqq4ihmnx17dx1rj1gapym3k5k-directxtex-may2026
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- directxmath
- spirv-reflect
- directxtex
- gpupad

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- directxmath
- spirv-reflect
- directxtex
- gpupad

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- directxmath
- directxtex
- spirv-reflect
