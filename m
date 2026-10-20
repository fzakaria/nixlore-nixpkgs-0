From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uroman-rs: init at 0.7.0
Date: Tue, 20 Oct 2026 00:16:15 +0000
Message-ID: <431646.c6280251011@nixpkgs.nixlore.dev>
In-Reply-To: <431646@nixpkgs.nixlore.dev>
References: <431646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431646#issuecomment-6280251011
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 431646`
Commit: [`ef4f17a3c48a264c9b59b061a743d6f167d39e7c`](https://github.com/NixOS/nixpkgs/commit/ef4f17a3c48a264c9b59b061a743d6f167d39e7c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ef4f17a3c48a264c9b59b061a743d6f167d39e7c..pull/431646/head))
Merge: [`87f443a2c720ed2c9a28aec8b28fad1ea2e3430a`](https://github.com/NixOS/nixpkgs/commit/87f443a2c720ed2c9a28aec8b28fad1ea2e3430a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39344605282/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1y5s9csdjp98caac2wg40mcgwjjk67mw-uroman-rs-0.6.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/albvfwswjmqpkwl6awz5ml2j069c889g-uroman-rs-0.6.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wdqjd9f0b2718ficif52a7bb4n7j8yhr-uroman-rs-0.6.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- uroman-rs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- uroman-rs

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- uroman-rs
