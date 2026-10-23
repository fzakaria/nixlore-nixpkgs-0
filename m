From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.conan-cli: 0.0.7 -> 0.0.8
Date: Fri, 23 Oct 2026 06:19:02 +0000
Message-ID: <556749.c6358794649@nixpkgs.nixlore.dev>
In-Reply-To: <556749@nixpkgs.nixlore.dev>
References: <556749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556749#issuecomment-6358794649
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 556749`
Commit: [`a1811efd11fc70b9a42b500ae22be047c4d5cb10`](https://github.com/NixOS/nixpkgs/commit/a1811efd11fc70b9a42b500ae22be047c4d5cb10) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a1811efd11fc70b9a42b500ae22be047c4d5cb10..pull/556749/head))
Merge: [`1142e324f19ad8ff14e958068054fe9f6001a1c4`](https://github.com/NixOS/nixpkgs/commit/1142e324f19ad8ff14e958068054fe9f6001a1c4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39909692880/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cilk5aqayjc6pbybi61lb4pkrgah19r2-ocaml5.5.1-conan-lwt-0.0.8 \
  /nix/store/y1r7hcmkc9c2gddwppd9aninc1lb0zjy-ocaml5.5.1-conan-unix-0.0.8 \
  /nix/store/s28lhab1cqxaf8kq0z3x4i79799mfasl-ocaml5.5.1-conan-0.0.8 \
  /nix/store/4bfr2xn0labhxfpf2mbinh59bjjnzixm-ocaml5.5.1-conan-database-0.0.8 \
  /nix/store/acz2sx04if05rwms53za6dzni4727cpp-ocaml5.5.1-conan-cli-0.0.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q7fma5x8rl5nl0vv3gdjswic15wpv18r-ocaml5.5.1-conan-database-0.0.8 \
  /nix/store/6x0ackxmvcqpfqd0wdy3yhi325skg24a-ocaml5.5.1-conan-unix-0.0.8 \
  /nix/store/y5lmwvy8pqmfzfd3w2q9xz6qq3pwig63-ocaml5.5.1-conan-0.0.8 \
  /nix/store/s3igyv451ia5nz280q7sdap3kcjb5gln-ocaml5.5.1-conan-cli-0.0.8 \
  /nix/store/14rf396rdj7ax1pkl6i54jwih18bsp45-ocaml5.5.1-conan-lwt-0.0.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5k2rdh5svwszp7b4q6l1nn8vhwlgmi4f-ocaml5.5.1-conan-lwt-0.0.8 \
  /nix/store/l94m3s4bl06jycpk1ki1cdn4hzgb3ll4-ocaml5.5.1-conan-unix-0.0.8 \
  /nix/store/hjwxqpzl246n4q5idvhnz1r83ixhd6cx-ocaml5.5.1-conan-cli-0.0.8 \
  /nix/store/qx9f95vkmqpkb2w1g19va2442nc1kazm-ocaml5.5.1-conan-database-0.0.8 \
  /nix/store/blz4bm5zj66y96b9d8p9c6j5a8cnsmpk-ocaml5.5.1-conan-0.0.8
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- ocamlPackages.conan (ocamlPackages_latest.conan)
- ocamlPackages.conan-database (ocamlPackages_latest.conan-database)
- ocamlPackages.conan-unix (ocamlPackages_latest.conan-unix)
- ocamlPackages.conan-cli (ocamlPackages_latest.conan-cli)
- ocamlPackages.conan-lwt (ocamlPackages_latest.conan-lwt)

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- ocamlPackages.conan (ocamlPackages_latest.conan)
- ocamlPackages.conan-database (ocamlPackages_latest.conan-database)
- ocamlPackages.conan-lwt (ocamlPackages_latest.conan-lwt)
- ocamlPackages.conan-unix (ocamlPackages_latest.conan-unix)
- ocamlPackages.conan-cli (ocamlPackages_latest.conan-cli)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- ocamlPackages.conan (ocamlPackages_latest.conan)
- ocamlPackages.conan-cli (ocamlPackages_latest.conan-cli)
- ocamlPackages.conan-database (ocamlPackages_latest.conan-database)
- ocamlPackages.conan-lwt (ocamlPackages_latest.conan-lwt)
- ocamlPackages.conan-unix (ocamlPackages_latest.conan-unix)
