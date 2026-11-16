From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libeduvpn-common: 5.0.3 -> 5.0.4
Date: Mon, 16 Nov 2026 21:51:32 +0000
Message-ID: <588846.c6930470509@nixpkgs.nixlore.dev>
In-Reply-To: <588846@nixpkgs.nixlore.dev>
References: <588846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588846#issuecomment-6930470509
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588846`
Commit: [`6f100ea25ec024efe9688a3cd311bae798a4da86`](https://github.com/NixOS/nixpkgs/commit/6f100ea25ec024efe9688a3cd311bae798a4da86) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6f100ea25ec024efe9688a3cd311bae798a4da86..pull/588846/head))
Merge: [`3aaea1e738d16c2b12df1db29e22a001adac6b1a`](https://github.com/NixOS/nixpkgs/commit/3aaea1e738d16c2b12df1db29e22a001adac6b1a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43963794380/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rkfw02vyzdcwwcfp2vl0q3acc5zhy2f1-eduvpn-client-4.7.3-dist \
  /nix/store/a8q2wn4jhkkb6lvx1gxfy4h07synl8p5-python3.13-eduvpn-common-5.0.4 \
  /nix/store/wallb20haa230z48x8ha2l54b5dmy6jd-eduvpn-client-4.7.3 \
  /nix/store/p9zg52rd4vazxwda3bwz10pwkn50c64r-libeduvpn-common-5.0.4 \
  /nix/store/q59a7ay66sfcgwcyfgs7c84isfcrdfsq-python3.14-eduvpn-common-5.0.4-dist \
  /nix/store/084557mmn9jabs4hch6f7xly5pi2r73g-python3.13-eduvpn-common-5.0.4-dist \
  /nix/store/j3yiy1man30ss5lwm50bp2ikczdxljfn-python3.14-eduvpn-common-5.0.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iwyzrsz459ja2dhnr2b1vvghgf97q4d8-python3.13-eduvpn-common-5.0.4 \
  /nix/store/3synzfcw8mqpmhzgqmzbny59mcb3jccx-eduvpn-client-4.7.3-dist \
  /nix/store/d67yz6g6i0hh5kvbgvbzmcd1hhb87r1r-python3.14-eduvpn-common-5.0.4-dist \
  /nix/store/ji8mly279ljnrwqd0x66zcs8xkxm77sx-python3.14-eduvpn-common-5.0.4 \
  /nix/store/zgyrwx7zwaj1wnqy2mvnpmzqy7cphlhh-libeduvpn-common-5.0.4 \
  /nix/store/z38bn25wnwgsas2njn1jz4nkay2cy60w-eduvpn-client-4.7.3 \
  /nix/store/4w8skilbnfna86jszd4wp4i51wgd8ijr-python3.13-eduvpn-common-5.0.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- libeduvpn-common
- python313Packages.eduvpn-common
- python314Packages.eduvpn-common
- eduvpn-client

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- libeduvpn-common
- python313Packages.eduvpn-common
- python314Packages.eduvpn-common
- eduvpn-client
