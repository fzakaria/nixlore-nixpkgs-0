From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fulcio: 1.8.8 -> 1.10.0
Date: Wed, 11 Nov 2026 12:36:46 +0000
Message-ID: <585934.c6795993502@nixpkgs.nixlore.dev>
In-Reply-To: <585934@nixpkgs.nixlore.dev>
References: <585934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585934#issuecomment-6795993502
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585934`
Commit: [`cc4579b459bdd8961f4a63d82ea5d2e905fdc340`](https://github.com/NixOS/nixpkgs/commit/cc4579b459bdd8961f4a63d82ea5d2e905fdc340) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cc4579b459bdd8961f4a63d82ea5d2e905fdc340..pull/585934/head))
Merge: [`b75aca239acd9f54d3c002f54ea372872d9e377a`](https://github.com/NixOS/nixpkgs/commit/b75aca239acd9f54d3c002f54ea372872d9e377a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43020678951/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8183hrpss0gqay7lnmrk49vwj6k2p8cf-fulcio-1.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jjnrp1iav14n92pqvf8zd343am1i5by9-fulcio-1.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fulcio

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fulcio

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- fulcio
