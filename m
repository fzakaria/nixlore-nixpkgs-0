From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.alcobar: 0.3.2 -> 0.4.0
Date: Sat, 24 Oct 2026 23:48:31 +0000
Message-ID: <577878.c6391057154@nixpkgs.nixlore.dev>
In-Reply-To: <577878@nixpkgs.nixlore.dev>
References: <577878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577878#issuecomment-6391057154
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577878`
Commit: [`57513a11ea247d9b075c4bc25d970a0aa4ed3098`](https://github.com/NixOS/nixpkgs/commit/57513a11ea247d9b075c4bc25d970a0aa4ed3098) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/57513a11ea247d9b075c4bc25d970a0aa4ed3098..pull/577878/head))
Merge: [`182a3ba443c8b821b2ea621d029aa2debb695056`](https://github.com/NixOS/nixpkgs/commit/182a3ba443c8b821b2ea621d029aa2debb695056)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40143263356/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kd6zmffwaq0gm6pdqs4wsl2q1bmpzb67-ocaml5.5.1-tw-0-unstable-2026-06-23-lib \
  /nix/store/3xnhbmh91k63dax6g3j02hdrqs5plzsp-ocaml5.5.1-alcobar-0.4.0 \
  /nix/store/b787hplilsmwchbvm46vb4hci1siv02g-ocaml5.5.1-cascade-1.1.0 \
  /nix/store/g3kw9ysd6m3sfqnx4xq77dfm2zp1zf7q-ocaml5.5.1-tw-0-unstable-2026-06-23-bin \
  /nix/store/g0drvz9jkardlxiqvl6h955gm8fkm20m-ocaml5.5.1-tw-0-unstable-2026-06-23
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jyqpqq90l42hm88x2fb61fs4lxf0rw1z-ocaml5.5.1-tw-0-unstable-2026-06-23-lib \
  /nix/store/fmmpdvgi488c7f44yywzakqrqy1rwpl1-ocaml5.5.1-alcobar-0.4.0 \
  /nix/store/n1ysqk7j3hpb3dcbm3dd47wlnvawfv9h-ocaml5.5.1-tw-0-unstable-2026-06-23 \
  /nix/store/9kbbaqkawbr6z0ic6ifx7x29097cl4vh-ocaml5.5.1-tw-0-unstable-2026-06-23-bin \
  /nix/store/i8fr0f02a54cqqkv0fg0k4wimsmialpm-ocaml5.5.1-cascade-1.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b58w3mimw36zg2908mcrn5h5bf6jr2q1-ocaml5.5.1-tw-0-unstable-2026-06-23 \
  /nix/store/7pk692kg63vj6nki3n3zich4587mplnw-ocaml5.5.1-alcobar-0.4.0 \
  /nix/store/vbh7cianb15nw3fp64kfni9ckhg16j73-ocaml5.5.1-cascade-1.1.0 \
  /nix/store/cl524c78p92j1qw32w1qgj36n590c1zz-ocaml5.5.1-tw-0-unstable-2026-06-23-lib \
  /nix/store/hx3c8z2wxi25mx8kgm6780gidr0b1m1h-ocaml5.5.1-tw-0-unstable-2026-06-23-bin
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ocamlPackages.alcobar (ocamlPackages_latest.alcobar)
- ocamlPackages.cascade (ocamlPackages_latest.cascade)
- tw (ocamlPackages_latest.tw, ocamlPackages.tw)

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- ocamlPackages.alcobar (ocamlPackages_latest.alcobar)
- ocamlPackages.cascade (ocamlPackages_latest.cascade)
- tw (ocamlPackages_latest.tw, ocamlPackages.tw)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- ocamlPackages.alcobar (ocamlPackages_latest.alcobar)
- ocamlPackages.cascade (ocamlPackages_latest.cascade)
- tw (ocamlPackages.tw)
