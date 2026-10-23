From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-warp: 2026.8.2110.0 -> 2026.8.2115.0
Date: Fri, 23 Oct 2026 22:23:38 +0000
Message-ID: <577840.c6375927060@nixpkgs.nixlore.dev>
In-Reply-To: <577840@nixpkgs.nixlore.dev>
References: <577840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577840#issuecomment-6375927060
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577840`
Commit: [`d0fdd02155a254227dce86380a58a4bf94f1e56f`](https://github.com/NixOS/nixpkgs/commit/d0fdd02155a254227dce86380a58a4bf94f1e56f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d0fdd02155a254227dce86380a58a4bf94f1e56f..pull/577840/head))
Merge: [`04887876e562f7cbcb7d26328f7e506711761168`](https://github.com/NixOS/nixpkgs/commit/04887876e562f7cbcb7d26328f7e506711761168)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40032155242/attempts/1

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
