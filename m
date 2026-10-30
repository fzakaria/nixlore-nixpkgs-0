From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liboqs: 0.15.0 -> 0.16.0
Date: Fri, 30 Oct 2026 22:25:29 +0000
Message-ID: <543164.c6534793599@nixpkgs.nixlore.dev>
In-Reply-To: <543164@nixpkgs.nixlore.dev>
References: <543164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543164#issuecomment-6534793599
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 543164`
Commit: [`60297a4f16597de796c861205f9e01272a448ac4`](https://github.com/NixOS/nixpkgs/commit/60297a4f16597de796c861205f9e01272a448ac4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/60297a4f16597de796c861205f9e01272a448ac4..pull/543164/head))
Merge: [`e33dc43e84d6c7be6aadda1f61c3a1eaef1d519b`](https://github.com/NixOS/nixpkgs/commit/e33dc43e84d6c7be6aadda1f61c3a1eaef1d519b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41134785998/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hcb4jq5r87z5jinl4mdrrc1wvh36jriw-openssl-3.5.9-man \
  /nix/store/ya0zs16vhdvhl3bkflgapbnkq3jir5x7-oqs-provider-0.11.0-unstable-2026-08-28 \
  /nix/store/ig7n1q01310py64xgwbggm78z7im14d1-openssl-3.5.9-bin \
  /nix/store/34alx1nyb3w6wb4ml4nkvhfby8rq5xk8-ivpn-service-3.16.1 \
  /nix/store/4j6sjyb768zbscqxa96m2jl7j7r68hph-openssl-3.5.9-doc \
  /nix/store/xa9ggi8qgkhpmxipgs42mzxzlxyb5f1v-ivpn-ui-3.16.1 \
  /nix/store/j4xlh6bviq16fwpqdc7fnvjgqgif0vz2-openssl-3.5.9-dev \
  /nix/store/x2xgh6v78kga5xx76cppxmfcvww62xyb-openssl-3.5.9-debug \
  /nix/store/5dv9a9b9ljwjr8cxh6qdip8kf87i0l95-openssl-3.5.9 \
  /nix/store/clp96fbigzb1qqyf6rx7rsx6zxvyrgbs-liboqs-0.16.0 \
  /nix/store/7ivw0ygq4a5zj4lms22z27lc2afpjgcg-liboqs-0.16.0-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gvi7brrjqalajd57r73aivgh7sg1kwlj-liboqs-0.16.0 \
  /nix/store/z996xp9y646n9h0ny0m9d7pk1hjh2lid-openssl-3.5.9 \
  /nix/store/46g2i40l1sky11792n513rmjavncv4d5-openssl-3.5.9-dev \
  /nix/store/42fgz9c1a2630vdppbx0jd66vj6nnd0l-oqs-provider-0.11.0-unstable-2026-08-28 \
  /nix/store/65f17wh18d0x3zvh0ydidyfh9hw459nx-openssl-3.5.9-doc \
  /nix/store/237b5rpdqn7jfzazry8mkkyvqqjw3x54-openssl-3.5.9-debug \
  /nix/store/hp3c9l94sd05vhmnvx2c18g1x78jh05c-ivpn-service-3.16.1 \
  /nix/store/45iqq9nrsgsl4ch472q65axn8qnwkzzy-openssl-3.5.9-bin \
  /nix/store/9mqmpwsdc4gp7srr831s7drnb2ifpfc5-liboqs-0.16.0-dev \
  /nix/store/maid32qjlakdm1v74vd9mbxaqrmgy881-openssl-3.5.9-man
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jcxzq0k2zpd88ivabx304bjbpmkjm0z7-openssl-3.5.9-dev \
  /nix/store/sll2kgbci1svglwnghan3l1fw6nqci9b-liboqs-0.16.0 \
  /nix/store/0c8wrlnwrm4x22bmir8n574m9dgkadfc-openssl-3.5.9-doc \
  /nix/store/98czsk0y7immwv8jja2vjx9xpfk2x7cr-liboqs-0.16.0-dev \
  /nix/store/sqja6sj45w20xqlcdj5vahgrqa46ampx-oqs-provider-0.11.0-unstable-2026-08-28 \
  /nix/store/6g5xnq9sk11kb9jw7kyqrzaza1yi7kpg-openssl-3.5.9-bin \
  /nix/store/cr9dkvskvphg1ispqvdv4bl19fi1vb5g-openssl-3.5.9-man \
  /nix/store/5bqa1qv0bbgasplkdrjdzc1nr8wnglgv-openssl-3.5.9
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- liboqs
- openssl_oqs
- oqs-provider
- ivpn-service
- ivpn-ui

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- liboqs
- oqs-provider
- openssl_oqs
- ivpn-service

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- liboqs
- openssl_oqs
- oqs-provider
