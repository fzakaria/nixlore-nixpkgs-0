From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/river: init, kwm: init at 0.3.0, kwim: init at 0.2.0
Date: Fri, 16 Oct 2026 07:48:09 +0000
Message-ID: <550395.c6210708426@nixpkgs.nixlore.dev>
In-Reply-To: <550395@nixpkgs.nixlore.dev>
References: <550395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550395#issuecomment-6210708426
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 550395`
Commit: [`df510b6925e88dbc93f5aa147de02dcf7b69d390`](https://github.com/NixOS/nixpkgs/commit/df510b6925e88dbc93f5aa147de02dcf7b69d390) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df510b6925e88dbc93f5aa147de02dcf7b69d390..pull/550395/head))
Merge: [`92097eb4f99b758540fff48edb2fcb18fb85059e`](https://github.com/NixOS/nixpkgs/commit/92097eb4f99b758540fff48edb2fcb18fb85059e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/38868764524/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ihqkk2qz8nb03zswp87c2gmi1lvg41dv-kwm-0.3.0 \
  /nix/store/hh8pp5mp1wwclwyzqxk61612f5jaabns-kwim-0.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pq7r1hdj88c2rchm0cpxqmz6vsl7cxwv-kwim-0.2.0 \
  /nix/store/zz95w1rmhjglpb1n95hnrarqdifz2pjr-kwm-0.3.0
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- tests.nixos-functions.nixos-test
- nixos-install-tools

  :white_check_mark: 2 packages built:

- kwim
- kwm

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- tests.nixos-functions.nixos-test
- nixos-install-tools

  :white_check_mark: 2 packages built:

- kwim
- kwm

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
