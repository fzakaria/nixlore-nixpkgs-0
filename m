From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.tsdl: 1.2.0 -> 1.3.0
Date: Sat, 31 Oct 2026 08:42:44 +0000
Message-ID: <504360.c6541277995@nixpkgs.nixlore.dev>
In-Reply-To: <504360@nixpkgs.nixlore.dev>
References: <504360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504360#issuecomment-6541277995
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 504360 --eval local`
Commit: [`b14d261036cdf72218a17db820678cd4be9114c3`](https://github.com/NixOS/nixpkgs/commit/b14d261036cdf72218a17db820678cd4be9114c3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b14d261036cdf72218a17db820678cd4be9114c3..pull/504360/head))
Merge: [`303a941536e76d4f36c59274a3f2fde434c91489`](https://github.com/NixOS/nixpkgs/commit/303a941536e76d4f36c59274a3f2fde434c91489)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41183809986/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8kvfj1kwi52z8bfgdg3cf5madg8scn4d-ocaml5.5.1-tsdl-image-0.6 \
  /nix/store/343bg0kv5kc60rjgg00xwy54vy4qb99i-ocaml5.5.1-tsdl-mixer-0.6 \
  /nix/store/0naj3z6wni4bj34wj7gnhbwfn7jdh35j-liquidsoap-2.4.6 \
  /nix/store/ahpwpxpw7m3s6rgvaliwzl5sf1zax0lk-ocaml5.5.1-tsdl-ttf-0.6 \
  /nix/store/rjnjwr3vn9glxnkwhx2vmnwfphgsswin-ocaml5.5.1-tsdl-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4vgy7cfdiwh07v0435spsqmfc4y0kkkv-ocaml5.5.1-tsdl-mixer-0.6 \
  /nix/store/91qr72da0zp73hx5h94vh5q7pk68y47b-ocaml5.5.1-tsdl-image-0.6 \
  /nix/store/ydpx9i9dm0ca64jmra4rc2zab7ac51m4-liquidsoap-2.4.6 \
  /nix/store/a2dihmaykd15laa3afn5kj6avf77svqs-ocaml5.5.1-tsdl-ttf-0.6 \
  /nix/store/0ra182wnwn23sgg50cyqrkdx07g1gsdr-ocaml5.5.1-tsdl-1.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k4mfbs9q1cxdzifyv92ckxr1ind0kv1z-ocaml5.5.1-tsdl-mixer-0.6 \
  /nix/store/zjivic9axi5sw9a8mz4hpf5mqpmsvp0m-ocaml5.5.1-tsdl-image-0.6 \
  /nix/store/1kiq69f4h9fgymcqrc3vqqkwa7d7d6sf-ocaml5.5.1-tsdl-ttf-0.6 \
  /nix/store/kf19r0j592nkkb68xm4mywfdc80m4hgl-ocaml5.5.1-tsdl-1.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- ocamlPackages.tsdl (ocamlPackages_latest.tsdl)
- ocamlPackages.tsdl-mixer (ocamlPackages_latest.tsdl-mixer)
- ocamlPackages.tsdl-ttf (ocamlPackages_latest.tsdl-ttf)
- ocamlPackages.tsdl-image (ocamlPackages_latest.tsdl-image)
- liquidsoap

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- ocamlPackages.tsdl (ocamlPackages_latest.tsdl)
- ocamlPackages.tsdl-mixer (ocamlPackages_latest.tsdl-mixer)
- ocamlPackages.tsdl-ttf (ocamlPackages_latest.tsdl-ttf)
- ocamlPackages.tsdl-image (ocamlPackages_latest.tsdl-image)
- liquidsoap

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- ocamlPackages.tsdl (ocamlPackages_latest.tsdl)
- ocamlPackages.tsdl-image (ocamlPackages_latest.tsdl-image)
- ocamlPackages.tsdl-mixer (ocamlPackages_latest.tsdl-mixer)
- ocamlPackages.tsdl-ttf (ocamlPackages_latest.tsdl-ttf)
