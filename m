From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confluent-cli: 4.79.0 -> 4.82.0
Date: Fri, 30 Oct 2026 12:25:21 +0000
Message-ID: <578756.c6522793155@nixpkgs.nixlore.dev>
In-Reply-To: <578756@nixpkgs.nixlore.dev>
References: <578756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578756#issuecomment-6522793155
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 578756`
Commit: [`d47a68e88ea118078c14ea95c44feee55b799586`](https://github.com/NixOS/nixpkgs/commit/d47a68e88ea118078c14ea95c44feee55b799586) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d47a68e88ea118078c14ea95c44feee55b799586..pull/578756/head))
Merge: [`4d181e7832dcdc3e8a90b064ed93422233292c6d`](https://github.com/NixOS/nixpkgs/commit/4d181e7832dcdc3e8a90b064ed93422233292c6d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41053692633/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fvchi4szkx62lk03s19gk6cd9ciidkjw-confluent-cli-4.81.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/si45bg4s0rfi8vfrgd34wrcdrn7nvckg-confluent-cli-4.81.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ar8rdpvf4l2bh8i3p25yj5wzas0w00fp-confluent-cli-4.81.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- confluent-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- confluent-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- confluent-cli
