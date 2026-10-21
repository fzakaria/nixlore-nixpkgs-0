From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.awa: 0.6.1 -> 0.7.0
Date: Wed, 21 Oct 2026 03:43:05 +0000
Message-ID: <570997.c6307490477@nixpkgs.nixlore.dev>
In-Reply-To: <570997@nixpkgs.nixlore.dev>
References: <570997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570997#issuecomment-6307490477
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 570997`
Commit: [`68b0cdb0b9864e23ebe180b0794d0aba268fa605`](https://github.com/NixOS/nixpkgs/commit/68b0cdb0b9864e23ebe180b0794d0aba268fa605) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/68b0cdb0b9864e23ebe180b0794d0aba268fa605..pull/570997/head))
Merge: [`783a20b332acdb62facc187e0bce03c86723b321`](https://github.com/NixOS/nixpkgs/commit/783a20b332acdb62facc187e0bce03c86723b321)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39539296343/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gm56sihl4ns81vvgvh914ca6wf9x9pqk-ocaml5.5.1-plotkicadsch-0.9.0 \
  /nix/store/gbl4i4qsblzf4ivh11jhs0k1gw5zq5jw-ocaml5.5.1-awa-0.7.0 \
  /nix/store/s7dxwwzsd3y7nvhcx2c2cif9r4wd82rp-ocaml5.5.1-irmin-git-3.11.0 \
  /nix/store/kvvcad9scj3wjpn3n3zjsbiflrzbpbjh-ocaml5.5.1-irmin-mirage-git-3.11.0 \
  /nix/store/hm6xmj3w237qb0qdrarprnxzx2w40n7j-ocaml5.5.1-irmin-graphql-3.11.0 \
  /nix/store/8vb3yidvq5kdg57sj7vbnp008b60na7z-ocaml5.5.1-irmin-mirage-graphql-3.11.0 \
  /nix/store/rl771p9x25sh2li4h3l9zfkr0pd87m5s-ocaml5.5.1-git-mirage-3.18.0 \
  /nix/store/bn6prbg0wgdwxqcfma8qxml8hgpw0b4d-ocaml5.5.1-awa-mirage-0.7.0 \
  /nix/store/kv43a733yf0plzannczisk5sl373rdjp-ocaml5.5.1-git-unix-3.18.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qpl99wyqrl6g3l58nbqgbjjjp94y8x48-ocaml5.5.1-irmin-graphql-3.11.0 \
  /nix/store/790b2mc50v70wk7pxhxd4zmdin4hnjp2-ocaml5.5.1-irmin-git-3.11.0 \
  /nix/store/7ipwsrm38bb2cl7jwrx3xrdi7nx4fyg4-ocaml5.5.1-awa-mirage-0.7.0 \
  /nix/store/30qgn28nhqjydmi3dibr3v86jy378s19-ocaml5.5.1-irmin-mirage-git-3.11.0 \
  /nix/store/4m1n1ai5l1y9ghlg291rfgf53h065d52-ocaml5.5.1-git-mirage-3.18.0 \
  /nix/store/a1vgl82n1aj9m1id98xq5clzgsixd8ix-ocaml5.5.1-awa-0.7.0 \
  /nix/store/7rhzr71lxvvnq9k6d3anqx6cya6fnvar-ocaml5.5.1-git-unix-3.18.0 \
  /nix/store/mwv5cnhx40m4br4nd6nqpg5b3651p90s-ocaml5.5.1-plotkicadsch-0.9.0 \
  /nix/store/9s97fzn6fmlymk37w7pp4hzmb8y14byl-ocaml5.5.1-irmin-mirage-graphql-3.11.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5s93rwdp90qp1rmay83akhg356gwvvc6-ocaml5.5.1-irmin-mirage-graphql-3.11.0 \
  /nix/store/dwmlrdsl29q54vgbmx3a29gvi13vz33q-ocaml5.5.1-awa-0.7.0 \
  /nix/store/2jcs4k4f4fjh0dqbmk1dy9w6v7aib13c-ocaml5.5.1-irmin-mirage-git-3.11.0 \
  /nix/store/71g74b7j3jlmp8daaj1sxbi60jgg3p55-ocaml5.5.1-irmin-git-3.11.0 \
  /nix/store/2xq676gj91ixg5jky7aca5k899zj2h9w-ocaml5.5.1-git-mirage-3.18.0 \
  /nix/store/c36l8cp22bnz9c674a761npcilawk2rf-ocaml5.5.1-awa-mirage-0.7.0 \
  /nix/store/j5nja53licysskrawsgir3xycshk5pcx-ocaml5.5.1-plotkicadsch-0.9.0 \
  /nix/store/alv82brgbywf2n0k5140k5nbkyxljvaf-ocaml5.5.1-git-unix-3.18.0 \
  /nix/store/lf2hlb1g6wa4n61rkc617fq25r4zws8g-ocaml5.5.1-irmin-graphql-3.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- ocamlPackages.awa (ocamlPackages_latest.awa)
- ocamlPackages.awa-mirage (ocamlPackages_latest.awa-mirage)
- ocamlPackages.git-mirage (ocamlPackages_latest.git-mirage)
- ocamlPackages.git-unix (ocamlPackages_latest.git-unix)
- ocamlPackages.irmin-graphql (ocamlPackages_latest.irmin-graphql)
- ocamlPackages.irmin-mirage-graphql (ocamlPackages_latest.irmin-mirage-graphql)
- ocamlPackages.irmin-mirage-git (ocamlPackages_latest.irmin-mirage-git)
- ocamlPackages.irmin-git (ocamlPackages_latest.irmin-git)
- ocamlPackages.plotkicadsch (ocamlPackages_latest.plotkicadsch)

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- ocamlPackages.awa (ocamlPackages_latest.awa)
- ocamlPackages.awa-mirage (ocamlPackages_latest.awa-mirage)
- ocamlPackages.git-mirage (ocamlPackages_latest.git-mirage)
- ocamlPackages.irmin-graphql (ocamlPackages_latest.irmin-graphql)
- ocamlPackages.git-unix (ocamlPackages_latest.git-unix)
- ocamlPackages.irmin-mirage-graphql (ocamlPackages_latest.irmin-mirage-graphql)
- ocamlPackages.irmin-mirage-git (ocamlPackages_latest.irmin-mirage-git)
- ocamlPackages.irmin-git (ocamlPackages_latest.irmin-git)
- ocamlPackages.plotkicadsch (ocamlPackages_latest.plotkicadsch)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 9 packages built:

- ocamlPackages.awa (ocamlPackages_latest.awa)
- ocamlPackages.awa-mirage (ocamlPackages_latest.awa-mirage)
- ocamlPackages.git-mirage (ocamlPackages_latest.git-mirage)
- ocamlPackages.git-unix (ocamlPackages_latest.git-unix)
- ocamlPackages.irmin-git (ocamlPackages_latest.irmin-git)
- ocamlPackages.irmin-graphql (ocamlPackages_latest.irmin-graphql)
- ocamlPackages.irmin-mirage-git (ocamlPackages_latest.irmin-mirage-git)
- ocamlPackages.irmin-mirage-graphql (ocamlPackages_latest.irmin-mirage-graphql)
- ocamlPackages.plotkicadsch (ocamlPackages_latest.plotkicadsch)
