From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfdump: 1.7.8 -> 1.7.10
Date: Fri, 23 Oct 2026 01:13:45 +0000
Message-ID: <560657.c6354995172@nixpkgs.nixlore.dev>
In-Reply-To: <560657@nixpkgs.nixlore.dev>
References: <560657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560657#issuecomment-6354995172
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 560657`
Commit: [`4230d3db7bf622401f0ecc433db54dbf3cbbce14`](https://github.com/NixOS/nixpkgs/commit/4230d3db7bf622401f0ecc433db54dbf3cbbce14) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4230d3db7bf622401f0ecc433db54dbf3cbbce14..pull/560657/head))
Merge: [`6b9fc51b2c3066044cdbc8f8a0271f892e703f41`](https://github.com/NixOS/nixpkgs/commit/6b9fc51b2c3066044cdbc8f8a0271f892e703f41)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39882286686/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/71xcxaqdg7q5jsn2ll14krgaq72axdfb-librenms-26.9.1.1 \
  /nix/store/davqvi9a5x8zx6h10cmarq0hy1kj7rhh-nfdump-1.7.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2z3qjnd27k1h90xz6cd43pkphyhp4kax-librenms-26.9.1.1 \
  /nix/store/4nv414vz8pnrbzxq3ak7zyrhaggnpc2c-nfdump-1.7.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3qlvlcprm9lgp3vy869g90q25v5743lv-nfdump-1.7.10
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- nfdump
- librenms

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- nfdump
- librenms

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nfdump
