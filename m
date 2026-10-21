From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpptest: 2.0.0 -> 2.0.1
Date: Wed, 21 Oct 2026 22:32:31 +0000
Message-ID: <567707.c6328012394@nixpkgs.nixlore.dev>
In-Reply-To: <567707@nixpkgs.nixlore.dev>
References: <567707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567707#issuecomment-6328012394
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567707`
Commit: [`839bbb92fbba36a045e412fd91315dd6c43e39e6`](https://github.com/NixOS/nixpkgs/commit/839bbb92fbba36a045e412fd91315dd6c43e39e6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/839bbb92fbba36a045e412fd91315dd6c43e39e6..pull/567707/head))
Merge: [`0157949ac94c98db0231fca56923a86730aceb53`](https://github.com/NixOS/nixpkgs/commit/0157949ac94c98db0231fca56923a86730aceb53)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39686617143/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6h9jhmdfxp3spbcn5sryv1gvvlbbfi4x-cpptest-2.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nn1y5mx8sbkhs0fc4c5cyjn1frwg6vnq-cpptest-2.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/43scwd34s4i3j8kg9lrybcw0yq955lsv-cpptest-2.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cpptest

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cpptest

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cpptest
