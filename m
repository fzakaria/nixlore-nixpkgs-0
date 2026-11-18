From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schemacrawler: 18.0.1 -> 18.0.3
Date: Wed, 18 Nov 2026 21:34:34 +0000
Message-ID: <589547.c6992293873@nixpkgs.nixlore.dev>
In-Reply-To: <589547@nixpkgs.nixlore.dev>
References: <589547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589547#issuecomment-6992293873
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589547`
Commit: [`808ff0a29f4e7375364c77a63cff499e27e909b3`](https://github.com/NixOS/nixpkgs/commit/808ff0a29f4e7375364c77a63cff499e27e909b3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/808ff0a29f4e7375364c77a63cff499e27e909b3..pull/589547/head))
Merge: [`ecfd3ddd0215532f245a5d95c599282f5b9a969a`](https://github.com/NixOS/nixpkgs/commit/ecfd3ddd0215532f245a5d95c599282f5b9a969a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44402027415/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fc8fqaw1kdnh69i13xb427lv14g4gi54-schemacrawler-18.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8fakiq1mvwnxj4rkzjnjpjkgqzsjrk5s-schemacrawler-18.0.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9msq0qgamy77x0yjj2yi8zndiny9824a-schemacrawler-18.0.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- schemacrawler

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- schemacrawler

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- schemacrawler
