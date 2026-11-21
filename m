From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kreya: 1.21.0 -> 1.22.0
Date: Sat, 21 Nov 2026 22:08:40 +0000
Message-ID: <591106.c7069969785@nixpkgs.nixlore.dev>
In-Reply-To: <591106@nixpkgs.nixlore.dev>
References: <591106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591106#issuecomment-7069969785
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591106`
Commit: [`3fbdb280c49446705e034c10e60d3cc52045b5b0`](https://github.com/NixOS/nixpkgs/commit/3fbdb280c49446705e034c10e60d3cc52045b5b0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3fbdb280c49446705e034c10e60d3cc52045b5b0..pull/591106/head))
Merge: [`f3e9175e9cb7850a8d5282e346fa81d0a509cef0`](https://github.com/NixOS/nixpkgs/commit/f3e9175e9cb7850a8d5282e346fa81d0a509cef0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44955008234/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g0k578jmsc9v77mdz5m29li5s1z6h00y-kreya-1.22.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kreya
