From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonata: 1.7.3 -> 1.7.4
Date: Fri, 30 Oct 2026 06:29:58 +0000
Message-ID: <578762.c6516524883@nixpkgs.nixlore.dev>
In-Reply-To: <578762@nixpkgs.nixlore.dev>
References: <578762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578762#issuecomment-6516524883
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 578762`
Commit: [`26b9255b269e2076df37f824b5713af6e951e83b`](https://github.com/NixOS/nixpkgs/commit/26b9255b269e2076df37f824b5713af6e951e83b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/26b9255b269e2076df37f824b5713af6e951e83b..pull/578762/head))
Merge: [`fc5d6bfcff7459991b5c36e2f39af69021e51ed3`](https://github.com/NixOS/nixpkgs/commit/fc5d6bfcff7459991b5c36e2f39af69021e51ed3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41014215153/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/payn8yp9v97p0rn8d25f07ymximaqvc9-sonata-1.7.4 \
  /nix/store/f3da6qcpf9h0s79clplv0g8945fx13h1-sonata-1.7.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qyda85n4y37hk00skklvfjy6jz57x6f0-sonata-1.7.4-dist \
  /nix/store/zz2c99ddlwcbd0zrpkbwhzzh3szw1xhy-sonata-1.7.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sonata

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sonata
