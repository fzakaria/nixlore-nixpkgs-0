From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-test: 0.19.2-1 -> 0.19.3-0
Date: Wed, 21 Oct 2026 06:35:24 +0000
Message-ID: <570660.c6309716061@nixpkgs.nixlore.dev>
In-Reply-To: <570660@nixpkgs.nixlore.dev>
References: <570660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570660#issuecomment-6309716061
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570660`
Commit: [`f8d47d842ffa2e2cd2873fce05ddeb1af1fd6f07`](https://github.com/NixOS/nixpkgs/commit/f8d47d842ffa2e2cd2873fce05ddeb1af1fd6f07) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f8d47d842ffa2e2cd2873fce05ddeb1af1fd6f07..pull/570660/head))
Merge: [`a48c36877cfc0af41bc81055799186c0e9103de0`](https://github.com/NixOS/nixpkgs/commit/a48c36877cfc0af41bc81055799186c0e9103de0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39555994993/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wyriqc857qgd2qplrj6h2lhgshj4zg8m-elm-test-0.19.3-0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y09i2bdwyk8dp2fws2szml5y4jqcj78c-elm-test-0.19.3-0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/inpjpxvvzmrd7kqcknzydalf5iv1n6c5-elm-test-0.19.3-0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- elmPackages.elm-test

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- elmPackages.elm-test

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- elmPackages.elm-test
