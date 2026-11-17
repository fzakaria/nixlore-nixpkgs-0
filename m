From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corrscope: 0.11.0 -> 0.11.1
Date: Tue, 17 Nov 2026 03:08:55 +0000
Message-ID: <588674.c6936858924@nixpkgs.nixlore.dev>
In-Reply-To: <588674@nixpkgs.nixlore.dev>
References: <588674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588674#issuecomment-6936858924
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588674`
Commit: [`e7d09d8c1125bfd4267ca819993df23bc1f5449a`](https://github.com/NixOS/nixpkgs/commit/e7d09d8c1125bfd4267ca819993df23bc1f5449a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e7d09d8c1125bfd4267ca819993df23bc1f5449a..pull/588674/head))
Merge: [`21c920ebd28c386169785b839e7025ba27be7c58`](https://github.com/NixOS/nixpkgs/commit/21c920ebd28c386169785b839e7025ba27be7c58)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43985499606/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/98z19405xzicvqnfxzkw14fw8x9iay83-corrscope-0.11.1 \
  /nix/store/f7gsjg611kl4ba6nbnrav6rds4gf27bp-corrscope-0.11.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lmvljlj3gcnzwj9kcwhqlirmwj25gzy8-corrscope-0.11.1-dist \
  /nix/store/1yh11yjmfy95vnwzgx86bgl3hd681p3z-corrscope-0.11.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3bkmp5pav51z9bqd1y6l25k33hjvrsbl-corrscope-0.11.1 \
  /nix/store/jc41gf0i9lqq9ih2w19kd4hfhqw3l4vi-corrscope-0.11.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- corrscope

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- corrscope

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- corrscope
