From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azpainter: 3.0.12 -> 3.0.13
Date: Sat, 21 Nov 2026 22:27:07 +0000
Message-ID: <591271.c7070190282@nixpkgs.nixlore.dev>
In-Reply-To: <591271@nixpkgs.nixlore.dev>
References: <591271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591271#issuecomment-7070190282
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591271`
Commit: [`6bac17ad657d7d68c7ab1ac5f519c838f583df35`](https://github.com/NixOS/nixpkgs/commit/6bac17ad657d7d68c7ab1ac5f519c838f583df35) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6bac17ad657d7d68c7ab1ac5f519c838f583df35..pull/591271/head))
Merge: [`288fd902033775f6d53d0f44754027402952cf49`](https://github.com/NixOS/nixpkgs/commit/288fd902033775f6d53d0f44754027402952cf49)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44956133390/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ph8kmksrh3ivcbdl88m5bgzkl1r2klag-azpainter-3.0.13
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7mbh38m0pa4adgsgz5srarbpb6l9x1sr-azpainter-3.0.13
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8kj4prcisw22fpq3siq41dg65y6sw02r-azpainter-3.0.13
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- azpainter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- azpainter

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- azpainter
