From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioice: 0.10.2 -> 0.15.1
Date: Wed, 11 Nov 2026 11:48:51 +0000
Message-ID: <586152.c6794999111@nixpkgs.nixlore.dev>
In-Reply-To: <586152@nixpkgs.nixlore.dev>
References: <586152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586152#issuecomment-6794999111
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586152`
Commit: [`0cf4527a90284d75a2f49d291f78d7ca8ddf162e`](https://github.com/NixOS/nixpkgs/commit/0cf4527a90284d75a2f49d291f78d7ca8ddf162e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0cf4527a90284d75a2f49d291f78d7ca8ddf162e..pull/586152/head))
Merge: [`571a5f1d1a300b98314624ba4f6d0ce6def6e930`](https://github.com/NixOS/nixpkgs/commit/571a5f1d1a300b98314624ba4f6d0ce6def6e930)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43014054426/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w87jz6z4wm7fjifnb7qxvd7krxxsxbkb-python3.14-aioice-0.13.0-dist \
  /nix/store/rcshciwiy0i5p2l9bqh469nvckrsgkqc-python3.13-aiortc-1.15.0 \
  /nix/store/54ikwcghsncn65fnsdclwxix0ysj4mbq-python3.14-aiortc-1.15.0 \
  /nix/store/d6wv756aagfiprlildk20w6kif81ajdl-python3.14-aioice-0.13.0 \
  /nix/store/686ys2mdwamzaamwaz8kbpad5ghdjiwz-python3.13-aioice-0.13.0 \
  /nix/store/lncs2i70d6lpdf6vxah05x8w1pk5fd7i-python3.13-aioice-0.13.0-dist \
  /nix/store/sbgphf12qf7cv43rw7n55d1nzlp1jbrz-python3.13-aiortc-1.15.0-dist \
  /nix/store/2l6yf6zs7m6g1kyypg9xvn93llgw26r0-python3.14-aiortc-1.15.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q5igc4dx698vdv1zbkg7q9raz68533v4-python3.13-aiortc-1.15.0-dist \
  /nix/store/zqdicz3rdlviwrn5y32dph9432w1ami9-python3.14-aiortc-1.15.0 \
  /nix/store/k9cfzdsnpz2infyqz670ifgbyykw1bal-python3.14-aiortc-1.15.0-dist \
  /nix/store/yp9zfr4y2naa3gppmj4nxq7cxbpahsqb-python3.14-aioice-0.13.0-dist \
  /nix/store/63yzdnq0s501xdmdlmgkxamgw2h847i5-python3.13-aioice-0.13.0 \
  /nix/store/3ba0zglk39b67aw57cj1vg7bm68mh4r2-python3.14-aioice-0.13.0 \
  /nix/store/j7m44a7iyf2z73v8sbdi2axlk3ypx0dc-python3.13-aiortc-1.15.0 \
  /nix/store/sk5x9iw6fzr84iwmg5x3b9abxm5ffxav-python3.13-aioice-0.13.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fa8f4bs7gkmx4by4r5if0igib2hhzzfv-python3.14-aiortc-1.15.0-dist \
  /nix/store/j30nfq75h30g4y1al2jlzlprdbz1xnd1-python3.14-aiortc-1.15.0 \
  /nix/store/jrd71wwqiwpip2aldqfs3a2sv1i03i2v-python3.13-aiortc-1.15.0-dist \
  /nix/store/2f4wzm2qv0i95qikp0rnd64j763j22w1-python3.13-aiortc-1.15.0 \
  /nix/store/gqajr6p7m2n9vi0mf3d0f87h4i3r4ikk-python3.14-aioice-0.13.0 \
  /nix/store/52kwpaz8ssnp03ssn7w3ks557svgxi17-python3.13-aioice-0.13.0-dist \
  /nix/store/r2ajg8n8b3lfiv18929lxz3mrsl9swzk-python3.13-aioice-0.13.0 \
  /nix/store/drzkdrv28vapia9dhy1q5izcmk5hypjg-python3.14-aioice-0.13.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.aioice
- python313Packages.aioice
- python314Packages.aiortc
- python313Packages.aiortc

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.aioice
- python314Packages.aioice
- python313Packages.aiortc
- python314Packages.aiortc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.aioice
- python313Packages.aiortc
- python314Packages.aioice
- python314Packages.aiortc
