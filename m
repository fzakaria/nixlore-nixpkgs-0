From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth-zoo: 2026.11.4 -> 2026.11.12
Date: Fri, 27 Nov 2026 04:09:34 +0000
Message-ID: <593589.c7209568322@nixpkgs.nixlore.dev>
In-Reply-To: <593589@nixpkgs.nixlore.dev>
References: <593589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593589#issuecomment-7209568322
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593589`
Commit: [`eba108bf02c24ce8d46e87d1424566da947207f6`](https://github.com/NixOS/nixpkgs/commit/eba108bf02c24ce8d46e87d1424566da947207f6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eba108bf02c24ce8d46e87d1424566da947207f6..pull/593589/head))
Merge: [`7630a95906ec12b8b57796c1ea08d7d9e029dae5`](https://github.com/NixOS/nixpkgs/commit/7630a95906ec12b8b57796c1ea08d7d9e029dae5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45937963445/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f3i5lzjr2bhx4vgh6za5hyhfzw7aka94-python3.13-unsloth-2026.11.4-dist \
  /nix/store/49xaxg41xf73d0c6wyqxk5ahmyisf3q7-python3.14-unsloth-2026.11.4 \
  /nix/store/96xf5hvj0kk2d5v76hvvb3248wn1grfz-python3.13-unsloth-zoo-2026.11.12 \
  /nix/store/pylwy5xrpy8i0q7swv4ymxmk6f1gjqi8-python3.14-unsloth-2026.11.4-dist \
  /nix/store/6jjziz4s5a0x4swsrf61wahhpxzih17b-python3.13-unsloth-zoo-2026.11.12-dist \
  /nix/store/5flgyv7vbj6ys686kd29yynl1227f303-python3.14-unsloth-zoo-2026.11.12-dist \
  /nix/store/yr9ly5y4ys8yv5pm87bjrp4jinklv1cc-python3.14-unsloth-zoo-2026.11.12 \
  /nix/store/3scc7z2gjip55qxjfd3nid1ca69jric2-python3.13-unsloth-2026.11.4
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.unsloth-zoo
- python313Packages.unsloth
- python314Packages.unsloth
- python314Packages.unsloth-zoo
