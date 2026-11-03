From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: 0.9.8 -> 0.10.0
Date: Tue, 03 Nov 2026 06:08:28 +0000
Message-ID: <582354.c6596759856@nixpkgs.nixlore.dev>
In-Reply-To: <582354@nixpkgs.nixlore.dev>
References: <582354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582354#issuecomment-6596759856
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582354`
Commit: [`71fabf7f02d995779990276028685c24d19e0ece`](https://github.com/NixOS/nixpkgs/commit/71fabf7f02d995779990276028685c24d19e0ece) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/71fabf7f02d995779990276028685c24d19e0ece..pull/582354/head))
Merge: [`dd733965b4e7c8d28b87b3e97c6156daca97a270`](https://github.com/NixOS/nixpkgs/commit/dd733965b4e7c8d28b87b3e97c6156daca97a270)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41584109406/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cbff5nqd3r4r7hkwx77fgpll4w8qnw53-handy-0.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- handy

---
### `aarch64-linux`

  :x: 1 package failed to build:

- handy

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- handy
