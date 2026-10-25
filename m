From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cedar: 4.13.0 -> 4.14.0
Date: Sun, 25 Oct 2026 11:10:26 +0000
Message-ID: <577217.c6396890613@nixpkgs.nixlore.dev>
In-Reply-To: <577217@nixpkgs.nixlore.dev>
References: <577217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577217#issuecomment-6396890613
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577217`
Commit: [`a073c085441fbe2d8c8df997119f4f95a1b68452`](https://github.com/NixOS/nixpkgs/commit/a073c085441fbe2d8c8df997119f4f95a1b68452) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a073c085441fbe2d8c8df997119f4f95a1b68452..pull/577217/head))
Merge: [`b34d73ddc0341e1249b0fdbc6e7e97350feda1e5`](https://github.com/NixOS/nixpkgs/commit/b34d73ddc0341e1249b0fdbc6e7e97350feda1e5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40185901506/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p06ckadiw3a95y6dp76929qndgq8jn3q-cedar-4.14.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8wq4b8wzskj9w1xbi8wsn5mhkh0b6q9g-cedar-4.14.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/apvp2xn44l2iyn5y1wgkyzjnh4y4p3dr-cedar-4.14.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cedar

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cedar

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cedar
