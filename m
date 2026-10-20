From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rusk: init at 0.7.3
Date: Tue, 20 Oct 2026 03:27:09 +0000
Message-ID: <434586.c6282631864@nixpkgs.nixlore.dev>
In-Reply-To: <434586@nixpkgs.nixlore.dev>
References: <434586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434586#issuecomment-6282631864
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 434586`
Commit: [`6086442ce4db00f2145102ffaab693631e8409d0`](https://github.com/NixOS/nixpkgs/commit/6086442ce4db00f2145102ffaab693631e8409d0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6086442ce4db00f2145102ffaab693631e8409d0..pull/434586/head))
Merge: [`1623e5924e6e2341da22c2db3453eb3dd10f4260`](https://github.com/NixOS/nixpkgs/commit/1623e5924e6e2341da22c2db3453eb3dd10f4260)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39363210747/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gg3lagf5v260i88qm3iawklypg673slc-rusk-0.7.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8n1ai61d7ihr8ynyz6nm9ppdhibynl44-rusk-0.7.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g0j6bp8000agm389051v23d163zjbm6s-rusk-0.7.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rusk

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rusk

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rusk
