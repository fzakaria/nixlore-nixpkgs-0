From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ticktick: 8.0.11 -> 8.0.20
Date: Wed, 21 Oct 2026 18:39:17 +0000
Message-ID: <568393.c6323692234@nixpkgs.nixlore.dev>
In-Reply-To: <568393@nixpkgs.nixlore.dev>
References: <568393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568393#issuecomment-6323692234
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568393`
Commit: [`8501bdf2fd0cf6e9269adcce9ce5382fff561e6e`](https://github.com/NixOS/nixpkgs/commit/8501bdf2fd0cf6e9269adcce9ce5382fff561e6e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8501bdf2fd0cf6e9269adcce9ce5382fff561e6e..pull/568393/head))
Merge: [`a0832a2cf56e0735df39fc2700b0c96c4e37a447`](https://github.com/NixOS/nixpkgs/commit/a0832a2cf56e0735df39fc2700b0c96c4e37a447)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39654206181/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xi3bf054bk05vl7qc1slgdm13xlvy3sh-ticktick-8.0.20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3yl48cfyc3r47z87pj27797jkb0zdv2m-ticktick-8.0.20
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ticktick

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ticktick

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
