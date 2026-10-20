From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seiri: init at 0.4.3
Date: Tue, 20 Oct 2026 07:05:33 +0000
Message-ID: <431095.c6285391111@nixpkgs.nixlore.dev>
In-Reply-To: <431095@nixpkgs.nixlore.dev>
References: <431095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431095#issuecomment-6285391111
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 431095`
Commit: [`2f52b0825142b416751ea82b1977ff7f54766cba`](https://github.com/NixOS/nixpkgs/commit/2f52b0825142b416751ea82b1977ff7f54766cba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2f52b0825142b416751ea82b1977ff7f54766cba..pull/431095/head))
Merge: [`26e1a2d8e3d648e4118fe27219b170975a0c1b9f`](https://github.com/NixOS/nixpkgs/commit/26e1a2d8e3d648e4118fe27219b170975a0c1b9f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39382081151/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yx6w2f3x1jdvfcmbjgns1wg2v2z5v13y-seiri-0.4.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q60qicc151c6da12hhv27hcbjv4pwxr8-seiri-0.4.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ps97dw6ndbgkk6hfys5a5q343s08l20y-seiri-0.4.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- seiri

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- seiri

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- seiri
