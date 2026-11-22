From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipcat: 0.26.0 -> 0.27.1
Date: Sun, 22 Nov 2026 03:23:44 +0000
Message-ID: <591570.c7073508443@nixpkgs.nixlore.dev>
In-Reply-To: <591570@nixpkgs.nixlore.dev>
References: <591570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591570#issuecomment-7073508443
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591570`
Commit: [`52cacaadde1dbf870b694eb3e5e37014d3fb540c`](https://github.com/NixOS/nixpkgs/commit/52cacaadde1dbf870b694eb3e5e37014d3fb540c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/52cacaadde1dbf870b694eb3e5e37014d3fb540c..pull/591570/head))
Merge: [`5a70455d9911a6ef05fc16a4a8516c52861c1ea3`](https://github.com/NixOS/nixpkgs/commit/5a70455d9911a6ef05fc16a4a8516c52861c1ea3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44979399686/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jamad705nc22qzjyldd3fd3nv1wwc1x5-clipcat-0.27.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/af7790rbj4i914975fb6ym3qwafk5np8-clipcat-0.27.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clipcat

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clipcat

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- clipcat
