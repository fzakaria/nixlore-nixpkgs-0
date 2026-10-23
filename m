From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _2bwm: 0.3 -> 0.4
Date: Fri, 23 Oct 2026 02:01:07 +0000
Message-ID: <559710.c6355588217@nixpkgs.nixlore.dev>
In-Reply-To: <559710@nixpkgs.nixlore.dev>
References: <559710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559710#issuecomment-6355588217
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559710`
Commit: [`d95afaeb05c66b61137f4442d6c245d428077295`](https://github.com/NixOS/nixpkgs/commit/d95afaeb05c66b61137f4442d6c245d428077295) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d95afaeb05c66b61137f4442d6c245d428077295..pull/559710/head))
Merge: [`4889b703826533db451e81f717c8c39b25b8352a`](https://github.com/NixOS/nixpkgs/commit/4889b703826533db451e81f717c8c39b25b8352a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39886951853/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9lnbcdgkvkhc3xjff0d3i71wa4j715x0-2bwm-0.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rdr4a8iqj449cipbiq21bbi00xs5960m-2bwm-0.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4q0jgix65yrhs92bs5zpnm49c4zlzm67-2bwm-0.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- _2bwm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- _2bwm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- _2bwm
