From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livepeer: 0.9.2 -> 0.10.0
Date: Wed, 11 Nov 2026 10:59:52 +0000
Message-ID: <586570.c6794022335@nixpkgs.nixlore.dev>
In-Reply-To: <586570@nixpkgs.nixlore.dev>
References: <586570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586570#issuecomment-6794022335
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586570`
Commit: [`625e2a76a6d0b225c6c285709e3e049a5f1b7173`](https://github.com/NixOS/nixpkgs/commit/625e2a76a6d0b225c6c285709e3e049a5f1b7173) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/625e2a76a6d0b225c6c285709e3e049a5f1b7173..pull/586570/head))
Merge: [`797987f56a4df1265a35aff80c326da3c07d7d82`](https://github.com/NixOS/nixpkgs/commit/797987f56a4df1265a35aff80c326da3c07d7d82)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43004528863/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lbsi9hba6m99iwspkkh34gbgbbx30w37-livepeer-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n8dvdpm577p71yv9zc60xkbhidmqg3sc-livepeer-0.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a9j57148k849qh0ibq763dlp5634y3jw-livepeer-0.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- livepeer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- livepeer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- livepeer
