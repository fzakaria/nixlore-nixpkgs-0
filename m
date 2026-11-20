From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gallery-dl: 1.32.19 -> 1.32.22
Date: Fri, 20 Nov 2026 21:31:45 +0000
Message-ID: <590707.c7051113905@nixpkgs.nixlore.dev>
In-Reply-To: <590707@nixpkgs.nixlore.dev>
References: <590707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590707#issuecomment-7051113905
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120213145.EgYSt2lN46yc3YTKes5a_wxdegSo6cZ1AHmhLhyqXxM@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590707`
Commit: [`3454a39f5460629c5524f89aeebf37acce145d50`](https://github.com/NixOS/nixpkgs/commit/3454a39f5460629c5524f89aeebf37acce145d50) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3454a39f5460629c5524f89aeebf37acce145d50..pull/590707/head))
Merge: [`9f31913619df6d4629f9776cc67a7beeae777e0d`](https://github.com/NixOS/nixpkgs/commit/9f31913619df6d4629f9776cc67a7beeae777e0d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44820095117/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xi1v9lib84vmdy9cy1ms5qgfj9h4iim2-gallery-dl-1.32.20-dist \
  /nix/store/y6ddda8gxdws5bfchdsyw407q2a5dchw-gallery-dl-1.32.20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a2nm4ac8v16fv4dbl52rakkyfc7ssd69-gallery-dl-1.32.20-dist \
  /nix/store/7kcj6j5pxyg2ixmj5c3m6qbd31r1cph3-gallery-dl-1.32.20
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a08k7c8nzgnzaq3sfddfd430cmnhpchp-gallery-dl-1.32.20-dist \
  /nix/store/w4l7kcx3sqh6jxjh2nn724wwmzzch0p6-gallery-dl-1.32.20
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gallery-dl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gallery-dl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gallery-dl
