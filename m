From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ldappool: 3.0.0 -> 3.1.0
Date: Thu, 19 Nov 2026 00:56:33 +0000
Message-ID: <589338.c6996297867@nixpkgs.nixlore.dev>
In-Reply-To: <589338@nixpkgs.nixlore.dev>
References: <589338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589338#issuecomment-6996297867
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589338`
Commit: [`1263ea20f7792bc6c0200cc683d8cc693dd7f680`](https://github.com/NixOS/nixpkgs/commit/1263ea20f7792bc6c0200cc683d8cc693dd7f680) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1263ea20f7792bc6c0200cc683d8cc693dd7f680..pull/589338/head))
Merge: [`ee9a657629d36fc68c40d6640bd05ddf965d7c2d`](https://github.com/NixOS/nixpkgs/commit/ee9a657629d36fc68c40d6640bd05ddf965d7c2d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44430019928/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2wychzm9akiddbf7vklgnzrgnvyl4l45-canaille-0.4.3-dist \
  /nix/store/z85nsng91rq36iqc1cwlfrig6m7l4v76-python3.13-ldappool-3.1.0-dist \
  /nix/store/gj18xdj1x8ax9af2skpzp9zkvgylmrpv-python3.14-ldappool-3.1.0-dist \
  /nix/store/rsxy8irc0kias3msz4jbliwzll503jpx-canaille-0.4.3 \
  /nix/store/k4m87gr5z7g522lvp2gw4fyhsg0yj050-python3.14-ldappool-3.1.0 \
  /nix/store/47ca5v1fn0izqkvn07ygnjavf0rsnizy-python3.13-ldappool-3.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mx7j2ayijnk6fcz7v1awsk9krgmqr3v7-python3.14-ldappool-3.1.0 \
  /nix/store/2byxl99x0f31h2z6ic7npspz66k7b7qh-canaille-0.4.3-dist \
  /nix/store/0vnlqldvw2i8qw4v707zfk47mqkais19-python3.13-ldappool-3.1.0-dist \
  /nix/store/4gvclqygb5sb7pzbn7x3r7x3is76d961-python3.13-ldappool-3.1.0 \
  /nix/store/skl245msi7vdldwkqsvdnmzmm2b96dfg-canaille-0.4.3 \
  /nix/store/c5pslcpnr0wv2r6bzd5x2fynnph9s2ba-python3.14-ldappool-3.1.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4flqib9gxyi3acvd0kxx11cnvn1pg8kh-python3.14-ldappool-3.1.0 \
  /nix/store/i1hb56cjismr35dc0p8mxlmr5rld23mv-python3.13-ldappool-3.1.0-dist \
  /nix/store/k80s3icryw9f0axb91bwcqyn9cc1iv9l-python3.14-ldappool-3.1.0-dist \
  /nix/store/vjw4l8503daxj4hcisxrj9n4ams0cqzj-python3.13-ldappool-3.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.ldappool
- python313Packages.ldappool
- canaille

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.ldappool
- python313Packages.ldappool
- canaille

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.ldappool
- python314Packages.ldappool
