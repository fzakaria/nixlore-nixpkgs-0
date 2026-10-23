From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-warp: 2026.8.2110.0 -> 2026.8.2115.0
Date: Fri, 23 Oct 2026 22:29:23 +0000
Message-ID: <576948.c6376005807@nixpkgs.nixlore.dev>
In-Reply-To: <576948@nixpkgs.nixlore.dev>
References: <576948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576948#issuecomment-6376005807
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576948`
Commit: [`9ecfb65831493ead9b982b3cf32411f961261c09`](https://github.com/NixOS/nixpkgs/commit/9ecfb65831493ead9b982b3cf32411f961261c09) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ecfb65831493ead9b982b3cf32411f961261c09..pull/576948/head))
Merge: [`1c269bff903ac711b70b0cbbc18f5f315e9dd3ee`](https://github.com/NixOS/nixpkgs/commit/1c269bff903ac711b70b0cbbc18f5f315e9dd3ee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40033290262/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vb47kjvisl1yl5mv58mbk1nfrqyq75x6-cloudflare-warp-2026.8.2115.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rmrq4cld46m55wfndna0zanyg6102ldk-cloudflare-warp-2026.8.2115.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l9cxd2pv7q7scqh3v2yp50da0sh97nj7-cloudflare-warp-2026.8.2115.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cloudflare-warp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cloudflare-warp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cloudflare-warp
