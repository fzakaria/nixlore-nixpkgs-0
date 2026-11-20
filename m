From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugin: 2025.0.1 -> 2026.0.0
Date: Fri, 20 Nov 2026 22:26:19 +0000
Message-ID: <590192.c7052114580@nixpkgs.nixlore.dev>
In-Reply-To: <590192@nixpkgs.nixlore.dev>
References: <590192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590192#issuecomment-7052114580
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590192`
Commit: [`25c86badc95f1f0393263c118a6086c1eefca863`](https://github.com/NixOS/nixpkgs/commit/25c86badc95f1f0393263c118a6086c1eefca863) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/25c86badc95f1f0393263c118a6086c1eefca863..pull/590192/head))
Merge: [`6eb8893ceb6f446c16fefe932ad0c896f188c442`](https://github.com/NixOS/nixpkgs/commit/6eb8893ceb6f446c16fefe932ad0c896f188c442)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44818225971/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jcknv7ghgvj3bwdcmwkl87b0r1ss9g82-hugin-2026.0.0 \
  /nix/store/g9a6q7450ww3dfd69mhsa27qkvxwbk14-digikam-9.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nyy5mmxha2id51ixjz5hjm4s7f2z42jf-hugin-2026.0.0 \
  /nix/store/wy6vis0llk6a5k1dcwdz8jdpq6i8dmjy-digikam-9.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- hugin
- digikam

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- hugin
- digikam
