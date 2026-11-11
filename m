From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rumdl: 0.3.2 -> 0.3.3
Date: Wed, 11 Nov 2026 09:00:30 +0000
Message-ID: <586610.c6791633771@nixpkgs.nixlore.dev>
In-Reply-To: <586610@nixpkgs.nixlore.dev>
References: <586610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586610#issuecomment-6791633771
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586610`
Commit: [`29bf1d31a79eaa312c5f44c9728719f3d044585b`](https://github.com/NixOS/nixpkgs/commit/29bf1d31a79eaa312c5f44c9728719f3d044585b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29bf1d31a79eaa312c5f44c9728719f3d044585b..pull/586610/head))
Merge: [`771d694a332d861ad9265bb0e282809333782b0b`](https://github.com/NixOS/nixpkgs/commit/771d694a332d861ad9265bb0e282809333782b0b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42986962335/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hcjnqdjk1p5zsks60y8hngxwr23qv36g-rumdl-0.3.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7smh83lcrcah77zm30r3gfnh20fppsbj-rumdl-0.3.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z2l400rjvyn85frj8rfqbidjlxgrx4rz-rumdl-0.3.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rumdl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rumdl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rumdl
