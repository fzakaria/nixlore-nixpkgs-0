From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homer: 26.08.3 -> 26.11.2
Date: Fri, 13 Nov 2026 08:10:59 +0000
Message-ID: <587269.c6847660928@nixpkgs.nixlore.dev>
In-Reply-To: <587269@nixpkgs.nixlore.dev>
References: <587269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587269#issuecomment-6847660928
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587269`
Commit: [`4e920477d1f91b0709ecbbe2c5bffcf171afe9c5`](https://github.com/NixOS/nixpkgs/commit/4e920477d1f91b0709ecbbe2c5bffcf171afe9c5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4e920477d1f91b0709ecbbe2c5bffcf171afe9c5..pull/587269/head))
Merge: [`72786b25e368b992c89ce19b3533c9bc8a35b4d9`](https://github.com/NixOS/nixpkgs/commit/72786b25e368b992c89ce19b3533c9bc8a35b4d9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43390258373/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l2a9wpvs6wfflk3nhjnjxg539ab3brbp-homer-26.11.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g5214qkck8yy6hxay39jvvi84gl7aalp-homer-26.11.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x48xbqx4bb7k3sbcazsli27l71v21927-homer-26.11.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- homer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- homer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- homer
