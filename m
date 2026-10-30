From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] async-profiler: 4.5 -> 4.6
Date: Fri, 30 Oct 2026 11:18:04 +0000
Message-ID: <579117.c6521374523@nixpkgs.nixlore.dev>
In-Reply-To: <579117@nixpkgs.nixlore.dev>
References: <579117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579117#issuecomment-6521374523
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579117`
Commit: [`a34769ba5593d963c3be30020e711259be817574`](https://github.com/NixOS/nixpkgs/commit/a34769ba5593d963c3be30020e711259be817574) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a34769ba5593d963c3be30020e711259be817574..pull/579117/head))
Merge: [`fc537dd5326368412304663fc24f1ed2e4371e97`](https://github.com/NixOS/nixpkgs/commit/fc537dd5326368412304663fc24f1ed2e4371e97)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41042790165/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zkvrffdwkfkzkgsx25jdpwknpszrkp57-async-profiler-4.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x2rfz1i3gr0kkn6ni6b1q52bsci9xl7d-async-profiler-4.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1j2f527f6rdz1lx2iq407nzvpr0h0b3x-async-profiler-4.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- async-profiler

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- async-profiler

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- async-profiler
