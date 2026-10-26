From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpac-unstable: 26.07.0-unstable-2026-08-04 -> 26.07.0-unstable-2026-11-06
Date: Mon, 26 Oct 2026 21:28:07 +0000
Message-ID: <518151.c6427763189@nixpkgs.nixlore.dev>
In-Reply-To: <518151@nixpkgs.nixlore.dev>
References: <518151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518151#issuecomment-6427763189
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 518151`
Commit: [`ad35d7e6710df4b20dc911a91c46fcbf42973cb2`](https://github.com/NixOS/nixpkgs/commit/ad35d7e6710df4b20dc911a91c46fcbf42973cb2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ad35d7e6710df4b20dc911a91c46fcbf42973cb2..pull/518151/head))
Merge: [`8fab2b6e92692eabc7143a1f76003e70730e3252`](https://github.com/NixOS/nixpkgs/commit/8fab2b6e92692eabc7143a1f76003e70730e3252)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40403621167/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z8kl0x5nfbk3cp52a9rrjhvdgbslij6c-gpac-26.07.0-unstable-2026-10-19
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6kvmjm7c32yzij5dy3c4br7ap28d1yrn-gpac-26.07.0-unstable-2026-10-19
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/03sq3sc7qgdiwc46b3llq4212m50szb0-gpac-26.07.0-unstable-2026-10-19
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gpac-unstable

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gpac-unstable

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gpac-unstable
