From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headson: init at 0.17.1
Date: Thu, 06 Nov 2025 22:36:41 +0000
Message-ID: <457950.c3499672605@nixpkgs.nixlore.dev>
In-Reply-To: <457950@nixpkgs.nixlore.dev>
References: <457950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457950#issuecomment-3499672605
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 457950`
Commit: [`9c965c18e5abe194da2f13fe9b821c7743931e28`](https://github.com/NixOS/nixpkgs/commit/9c965c18e5abe194da2f13fe9b821c7743931e28) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9c965c18e5abe194da2f13fe9b821c7743931e28..pull/457950/head))
Merge: [`8973cac9f331a167569160abbdb8f2920f8e0c3c`](https://github.com/NixOS/nixpkgs/commit/8973cac9f331a167569160abbdb8f2920f8e0c3c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19151385406

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457950-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z3n2dhrw70y33klnag6v9gvq5zg7xq5z-headson-0.6.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457950-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6cipsjpxxagak2mdlzf2qyf6mjz88ynd-headson-0.6.7
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-457950-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/65yy00jkdqjdddbjpzddam4p9bz28kmh-headson-0.6.7
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-457950-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zkl3ks6hi54bdv1g1985kczsaijnpn9m-headson-0.6.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- headson

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- headson

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- headson

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- headson
