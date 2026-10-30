From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcpreplay: 4.6.1 -> 4.6.4
Date: Fri, 30 Oct 2026 11:33:22 +0000
Message-ID: <579068.c6521631610@nixpkgs.nixlore.dev>
In-Reply-To: <579068@nixpkgs.nixlore.dev>
References: <579068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579068#issuecomment-6521631610
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579068`
Commit: [`71c98f1ec2de1e08840990e79f742c338212dda5`](https://github.com/NixOS/nixpkgs/commit/71c98f1ec2de1e08840990e79f742c338212dda5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/71c98f1ec2de1e08840990e79f742c338212dda5..pull/579068/head))
Merge: [`48e6647d2838fb8f2dccd20689b1b7f223bd60eb`](https://github.com/NixOS/nixpkgs/commit/48e6647d2838fb8f2dccd20689b1b7f223bd60eb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41046219570/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i161ch9wcbcwhqp38flqjki64p270msp-tcpreplay-4.6.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5cbfa6c8aj60yfrhgfqkd3gf36g0vdgs-tcpreplay-4.6.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/54xzxz734x3qq2vh7qymjxm291rc573h-tcpreplay-4.6.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tcpreplay

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tcpreplay

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tcpreplay
