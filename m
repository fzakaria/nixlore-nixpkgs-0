From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-custodian: 0.9.52.0 -> 0.9.53.0
Date: Wed, 21 Oct 2026 13:00:36 +0000
Message-ID: <569327.c6316683960@nixpkgs.nixlore.dev>
In-Reply-To: <569327@nixpkgs.nixlore.dev>
References: <569327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569327#issuecomment-6316683960
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569327`
Commit: [`a18dca6ab58de8fc21d1a60be773f96dc861cd01`](https://github.com/NixOS/nixpkgs/commit/a18dca6ab58de8fc21d1a60be773f96dc861cd01) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a18dca6ab58de8fc21d1a60be773f96dc861cd01..pull/569327/head))
Merge: [`b761414725c8825d9b46cbf0749c739cf69650df`](https://github.com/NixOS/nixpkgs/commit/b761414725c8825d9b46cbf0749c739cf69650df)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39603539672/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4gnjh4n89gzv8q11j6d4v5zlmd5ns7gv-cloud-custodian-0.9.53.0-dist \
  /nix/store/wg2is0fzf4sqm7qck1djbafyiafxml65-cloud-custodian-0.9.53.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6i8jqw0m1dn87hv52zyxhbp4n3czb3yz-cloud-custodian-0.9.53.0-dist \
  /nix/store/rf6mg83dfsq9g0bxrz9g0s4s8f69chzl-cloud-custodian-0.9.53.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f52763yikmmx3bidv4qwgi0id7ylvv03-cloud-custodian-0.9.53.0 \
  /nix/store/n4ncfmq53xw00qymfr2x2ks75zid8j20-cloud-custodian-0.9.53.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cloud-custodian

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cloud-custodian

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cloud-custodian
