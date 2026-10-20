From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] metalang99: init at 1.13.5, datatype99: init at 1.6.5, slice99: init at 0.7.8, interface99: init at 1.0.2
Date: Tue, 20 Oct 2026 01:24:27 +0000
Message-ID: <482412.c6281128526@nixpkgs.nixlore.dev>
In-Reply-To: <482412@nixpkgs.nixlore.dev>
References: <482412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482412#issuecomment-6281128526
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 482412`
Commit: [`31643551b936b4989d9ad155322ca577dd5f447d`](https://github.com/NixOS/nixpkgs/commit/31643551b936b4989d9ad155322ca577dd5f447d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/31643551b936b4989d9ad155322ca577dd5f447d..pull/482412/head))
Merge: [`4cc3cf8371fe0a82feaaf09532b80f59d4fb6360`](https://github.com/NixOS/nixpkgs/commit/4cc3cf8371fe0a82feaaf09532b80f59d4fb6360)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39352884403/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j1rrpprp96i15yll0p4yszgwxlshi3gg-slice99-0.7.8 \
  /nix/store/j6l3jhfswfyfl5d7c7p4mgkmbpbh9a16-datatype99-1.6.5 \
  /nix/store/xd8gpwg1bkl15x76q44zqnygmrm7jpkd-metalang99-1.13.5 \
  /nix/store/k7j96mvqshr0di58c6d2wylkr41jf5pp-interface99-1.0.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/96s00j6kjjg9zw1ilc4z52vv0vydwd7n-interface99-1.0.2 \
  /nix/store/ikq9b5g6bmmjp4cdxxmkmkwrrc7kbp1a-datatype99-1.6.5 \
  /nix/store/j3zab9y7pp7k1dvkxjis3ln9qm7wyljx-metalang99-1.13.5 \
  /nix/store/7fl2988nygkk52siifpjchd09rq01znl-slice99-0.7.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qzw2c7yiyqfwwwzw3vb3n20zapdq0w4l-metalang99-1.13.5 \
  /nix/store/3vin4ssq1ai0bk88xh5fy40rcj26lqjw-slice99-0.7.8 \
  /nix/store/irhh3dpc09mcjl9xkqnq0dwk5562gzkl-interface99-1.0.2 \
  /nix/store/7bf9p4vrm6g59qndm3jk1qxwyfncw59m-datatype99-1.6.5
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- metalang99
- datatype99
- slice99
- interface99

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- interface99
- slice99
- metalang99
- datatype99

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- datatype99
- interface99
- metalang99
- slice99
