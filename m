From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memogram: 0.5.0 -> 26.10.0
Date: Mon, 19 Oct 2026 07:11:26 +0000
Message-ID: <575603.c6261757573@nixpkgs.nixlore.dev>
In-Reply-To: <575603@nixpkgs.nixlore.dev>
References: <575603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575603#issuecomment-6261757573
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575603`
Commit: [`ce124c05d521ef20827721eea526ced86b5a6b24`](https://github.com/NixOS/nixpkgs/commit/ce124c05d521ef20827721eea526ced86b5a6b24) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ce124c05d521ef20827721eea526ced86b5a6b24..pull/575603/head))
Merge: [`c83a80826111a42bc7b580e7221344437d5c0c53`](https://github.com/NixOS/nixpkgs/commit/c83a80826111a42bc7b580e7221344437d5c0c53)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39213985023/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/761s1bkyb5d88y0i85cww97xn8kns70f-memogram-26.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6lrz84d8m038clmp4fhw3yxjvc4fwy52-memogram-26.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- memogram

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- memogram

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
