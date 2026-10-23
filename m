From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-gazelle: 0.52.2 -> 2.0.0-3
Date: Fri, 23 Oct 2026 10:09:47 +0000
Message-ID: <554063.c6362520934@nixpkgs.nixlore.dev>
In-Reply-To: <554063@nixpkgs.nixlore.dev>
References: <554063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554063#issuecomment-6362520934
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554063`
Commit: [`6c7274c39b363af73816d8d5db8eea0cb99cded0`](https://github.com/NixOS/nixpkgs/commit/6c7274c39b363af73816d8d5db8eea0cb99cded0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c7274c39b363af73816d8d5db8eea0cb99cded0..pull/554063/head))
Merge: [`54271e93a44d3f14d6ac1ea253a95b79a713806b`](https://github.com/NixOS/nixpkgs/commit/54271e93a44d3f14d6ac1ea253a95b79a713806b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39935573302/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rjf7jmm2cd2y6li4gqssqkp8942q4adx-bazel-gazelle-2.0.0-3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gnmnc6p8grlvrnyj6a6hxxais7rv0yzk-bazel-gazelle-2.0.0-3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hn9xarzdql8j5rhhpdsdzxqm40qcrrf4-bazel-gazelle-2.0.0-3
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- envoy

  :white_check_mark: 1 package built:

- bazel-gazelle

---
### `aarch64-linux`

  :x: 1 package failed to build:

- envoy

  :white_check_mark: 1 package built:

- bazel-gazelle

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bazel-gazelle
