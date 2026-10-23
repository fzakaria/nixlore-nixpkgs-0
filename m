From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] precious: 0.11.0 -> 1.0.0
Date: Fri, 23 Oct 2026 06:56:49 +0000
Message-ID: <555636.c6359339846@nixpkgs.nixlore.dev>
In-Reply-To: <555636@nixpkgs.nixlore.dev>
References: <555636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555636#issuecomment-6359339846
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 555636`
Commit: [`992d52ac4b9f0fcfe88648132543456cfb34fab6`](https://github.com/NixOS/nixpkgs/commit/992d52ac4b9f0fcfe88648132543456cfb34fab6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/992d52ac4b9f0fcfe88648132543456cfb34fab6..pull/555636/head))
Merge: [`05358a83e88e871ec6e516c1e6914bf4be53b0a0`](https://github.com/NixOS/nixpkgs/commit/05358a83e88e871ec6e516c1e6914bf4be53b0a0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39914042350/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qav5sdjicnxlvxx2m95qlpvrpc5yycls-precious-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rvcgwzbdnarlnf5f1kzqzkinhf2r607s-precious-1.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xlnnds2kf43p3wc4hsmwn6bn4aia6vxy-precious-1.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- precious

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- precious

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- precious
