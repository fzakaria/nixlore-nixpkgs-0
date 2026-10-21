From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mcstatus: 14.1.0 -> 14.2.0
Date: Wed, 21 Oct 2026 17:50:42 +0000
Message-ID: <568605.c6322730898@nixpkgs.nixlore.dev>
In-Reply-To: <568605@nixpkgs.nixlore.dev>
References: <568605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568605#issuecomment-6322730898
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568605`
Commit: [`b597e4704723c806f6a137ad45b895913fae3ada`](https://github.com/NixOS/nixpkgs/commit/b597e4704723c806f6a137ad45b895913fae3ada) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b597e4704723c806f6a137ad45b895913fae3ada..pull/568605/head))
Merge: [`b6e27b794e2e3ad943ece657fc72158ad55c3b22`](https://github.com/NixOS/nixpkgs/commit/b6e27b794e2e3ad943ece657fc72158ad55c3b22)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39645850857/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vabnbhc0gqqwy1qy6649csrrzvskpkv9-python3.13-mcstatus-14.2.0 \
  /nix/store/zm001whyk8p6wm0nnnhm6df5sj10d2bp-python3.14-mcstatus-14.2.0 \
  /nix/store/bjnsb2w69xa3vgz6ni3j62y2v7pc6152-python3.14-mcstatus-14.2.0 \
  /nix/store/jrkfnp99gsjyp02ra098pb7xclq6zvcb-python3.13-mcstatus-14.2.0-dist \
  /nix/store/r3gmwpl1ci8yh3q4axrr355lrwim3nl6-python3.14-mcstatus-14.2.0-dist \
  /nix/store/096380m81049czvv4f1af23gsi2l4s72-python3.14-mcstatus-14.2.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gc38pifkasg8l0kvc32sa5s3qpp1v34j-python3.13-mcstatus-14.2.0 \
  /nix/store/6hcj3nwr0argh0gkvn52s12k4ibq5ckv-python3.14-mcstatus-14.2.0 \
  /nix/store/ac5zd7mqhacifbsansnagc3spdsz90lk-python3.14-mcstatus-14.2.0-dist \
  /nix/store/mgih6654akajp390cgn4kc7rgryvdisx-python3.14-mcstatus-14.2.0-dist \
  /nix/store/8nsavgkmgl6nnvlpmcfif2kfg74sncx0-python3.13-mcstatus-14.2.0-dist \
  /nix/store/3hcd7q1d4m78xf08sa77navaxj8i29qb-python3.14-mcstatus-14.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xkk3fc8lpnffai51k8l7lj03aba638ar-python3.14-mcstatus-14.2.0-dist \
  /nix/store/2rbyim0rfc0x94j21cy3wx5zx9vrhplp-python3.13-mcstatus-14.2.0-dist \
  /nix/store/mv0rdl5lbcbxgfwszg6rh233f387n534-python3.14-mcstatus-14.2.0-dist \
  /nix/store/ciqzx1ipjywhid81n27c0wcycqcwah4s-python3.14-mcstatus-14.2.0 \
  /nix/store/5wpza5qcpb3fzha04cg44j8b54vy3qs9-python3.13-mcstatus-14.2.0 \
  /nix/store/iwg3m4ip83113ln1y2lnpsr4r40sn4ak-python3.14-mcstatus-14.2.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.minecraft_server

  :white_check_mark: 3 packages built:

- mcstatus
- python314Packages.mcstatus
- python313Packages.mcstatus

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.minecraft_server

  :white_check_mark: 3 packages built:

- mcstatus
- python314Packages.mcstatus
- python313Packages.mcstatus

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- mcstatus
- python313Packages.mcstatus
- python314Packages.mcstatus
