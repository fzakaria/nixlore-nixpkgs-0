From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subcat: 1.6.0 -> 1.6.1
Date: Fri, 30 Oct 2026 15:20:21 +0000
Message-ID: <575092.c6526318508@nixpkgs.nixlore.dev>
In-Reply-To: <575092@nixpkgs.nixlore.dev>
References: <575092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575092#issuecomment-6526318508
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 575092`
Commit: [`30fbe3535b4a1827e6f98edc2457937fa8c30b35`](https://github.com/NixOS/nixpkgs/commit/30fbe3535b4a1827e6f98edc2457937fa8c30b35) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/30fbe3535b4a1827e6f98edc2457937fa8c30b35..pull/575092/head))
Merge: [`81f802e861bd554bcd237fbda1f86dfe96751b92`](https://github.com/NixOS/nixpkgs/commit/81f802e861bd554bcd237fbda1f86dfe96751b92)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41078694576/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n5ari7rbiw5rs1kca5myv6hpfqjrmvz8-subcat-1.6.1 \
  /nix/store/x1i5kn7bp51fxkmj97ji2jsrs266bgrq-subcat-1.6.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jmj7md28j41ng86858ciw04plsp3bsws-subcat-1.6.1-dist \
  /nix/store/ys253gxjv061z4s0wrkhcqr8cjlx1vg9-subcat-1.6.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7d4i0i3g0nv5wp741pgpmjs28wb63l6i-subcat-1.6.1-dist \
  /nix/store/i34a709k28njj12b01b1zymg65z4fl1g-subcat-1.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- subcat

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- subcat

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- subcat
