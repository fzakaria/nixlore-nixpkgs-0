From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: 0.13.3 -> 0.13.4
Date: Sun, 22 Nov 2026 09:59:21 +0000
Message-ID: <591493.c7077497811@nixpkgs.nixlore.dev>
In-Reply-To: <591493@nixpkgs.nixlore.dev>
References: <591493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591493#issuecomment-7077497811
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591493`
Commit: [`331be97c808f3059ab66a523e08531d261aec60d`](https://github.com/NixOS/nixpkgs/commit/331be97c808f3059ab66a523e08531d261aec60d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/331be97c808f3059ab66a523e08531d261aec60d..pull/591493/head))
Merge: [`9b0e7cb0e47b0fe2216ab33f0a2591428f2d5a81`](https://github.com/NixOS/nixpkgs/commit/9b0e7cb0e47b0fe2216ab33f0a2591428f2d5a81)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45008119815/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hvvh9p6hq7g2953kfdmm1mq4bc9y68zh-open-webui-0.13.4-dist \
  /nix/store/2zp4ynjwkfq77886ysyhpj3vm8fjn8pb-open-webui-0.13.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gd7nn973k4mwdymgvpg4snpnmm5rz6fl-open-webui-0.13.4-dist \
  /nix/store/943l05f2lr2z7lyv389bkrcvzbkvfcqd-open-webui-0.13.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pfmjybwlib1435dwgapxy89x5xlz7y9z-open-webui-0.13.4 \
  /nix/store/b5va87r4z3kig49mj4jlah9ig6844g0s-open-webui-0.13.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- open-webui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- open-webui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- open-webui
