From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.downloader-cli: 0.3.4 -> 2019.11.15
Date: Sat, 31 Oct 2026 05:05:46 +0000
Message-ID: <518502.c6539362754@nixpkgs.nixlore.dev>
In-Reply-To: <518502@nixpkgs.nixlore.dev>
References: <518502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518502#issuecomment-6539362754
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 518502 --eval local`
Commit: [`5af78a0407edf420feb9216603002d454b0f6329`](https://github.com/NixOS/nixpkgs/commit/5af78a0407edf420feb9216603002d454b0f6329) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5af78a0407edf420feb9216603002d454b0f6329..pull/518502/head))
Merge: [`2beca3d2581e6303523ded79efb902185fa4aaf1`](https://github.com/NixOS/nixpkgs/commit/2beca3d2581e6303523ded79efb902185fa4aaf1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41168910725/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gbq8500a40rzlqwaz7f1l2ycs871c044-python3.14-downloader-cli-2019.11.15-dist \
  /nix/store/wgfc6y22d1s6wafygay6amqi85cnj3fb-python3.14-downloader-cli-2019.11.15 \
  /nix/store/afv9pcc589k35i621dcncb9qwi6c4mja-python3.13-downloader-cli-2019.11.15-dist \
  /nix/store/dwg3cps0ldzby6dxadw1whjzaydphlg7-python3.13-downloader-cli-2019.11.15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/97ggqq76qr28vkl3sg8pzmp8d5by3vlf-python3.13-downloader-cli-2019.11.15 \
  /nix/store/xzi94vabf64gzdp79nqdyss1mkw1p5qn-python3.13-downloader-cli-2019.11.15-dist \
  /nix/store/m1gqv4sqp1kyfwcp8ia96f3s7nnm4cqh-python3.14-downloader-cli-2019.11.15-dist \
  /nix/store/9inba2zddsd4imqa78lqbgaa7zfd8qqq-python3.14-downloader-cli-2019.11.15
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xpc12xnmlkznm5yizn1811qc5swnppf1-python3.13-downloader-cli-2019.11.15-dist \
  /nix/store/3kywss0jclvknwpy2bwdrl1y2haxm41c-python3.14-downloader-cli-2019.11.15-dist \
  /nix/store/3r5rnzh5qm93djjdhczpmcc5k0al26dy-python3.13-downloader-cli-2019.11.15 \
  /nix/store/5widl1b1pnmsqc8pnamxqsjv1c17y8ms-python3.14-downloader-cli-2019.11.15
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- ytmdl

  :white_check_mark: 2 packages built:

- python313Packages.downloader-cli
- python314Packages.downloader-cli

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ytmdl

  :white_check_mark: 2 packages built:

- python313Packages.downloader-cli
- python314Packages.downloader-cli

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ytmdl

  :white_check_mark: 2 packages built:

- python313Packages.downloader-cli
- python314Packages.downloader-cli
