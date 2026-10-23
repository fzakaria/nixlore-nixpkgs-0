From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.setuptools-dso: 2.12.3 -> 2.12.4
Date: Fri, 23 Oct 2026 05:13:28 +0000
Message-ID: <558010.c6357933580@nixpkgs.nixlore.dev>
In-Reply-To: <558010@nixpkgs.nixlore.dev>
References: <558010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558010#issuecomment-6357933580
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558010`
Commit: [`d7c69154d99d62120186f09d3699e5e66df42e5d`](https://github.com/NixOS/nixpkgs/commit/d7c69154d99d62120186f09d3699e5e66df42e5d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d7c69154d99d62120186f09d3699e5e66df42e5d..pull/558010/head))
Merge: [`9d3372b91f6072ab7d05059c90e4cf132f38dd96`](https://github.com/NixOS/nixpkgs/commit/9d3372b91f6072ab7d05059c90e4cf132f38dd96)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39898761189/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s2511pyib815bkx82jflbgayxp0rjrw8-python3.14-setuptools-dso-2.12.4 \
  /nix/store/6nynvbjcvhx7b4hjdvax8ybs4j88r2j7-skytemple-1.8.4 \
  /nix/store/f1rimlmnhks3y7j7gjcpqr8p0h3vyd9f-python3.13-tilequant-1.2.1 \
  /nix/store/8ig59jdchgfb7dsqszr0p1askyz09w3d-skytemple-1.8.4-dist \
  /nix/store/pgxx4i72b16glg0w77hkhbxjskv7c9c9-python3.14-setuptools-dso-2.12.4-dist \
  /nix/store/z4iqwya966qhr3ri7r95dr3rvahcgcmx-python3.13-setuptools-dso-2.12.4-dist \
  /nix/store/2zb0prjxl38srjjr9pkd75i9x6mc1xsw-python3.14-tilequant-1.2.1 \
  /nix/store/syqhiikgna8q03rjmyzpspvr9pvddr8b-python3.13-tilequant-1.2.1-dist \
  /nix/store/5r0kz03jjvs6hfv2b299vw5hvzpkrhvf-python3.14-tilequant-1.2.1-dist \
  /nix/store/rvrdfa9n5asgs0kkf70329qlz5ryv4dv-python3.13-setuptools-dso-2.12.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sar6nz5jgvhwd5n2gp3sk0wjzn4bhkfn-python3.13-tilequant-1.2.1-dist \
  /nix/store/dgv3q917fjim0wdv1px7jv9nax5y6kjc-python3.14-tilequant-1.2.1-dist \
  /nix/store/q81bpagzaj3jl731kjf7qfizkl6062ly-python3.14-setuptools-dso-2.12.4 \
  /nix/store/hiqwmjc48f38hq15vkm7his3nzjzg2dm-python3.13-setuptools-dso-2.12.4 \
  /nix/store/0qcrpggvljh2lhbicz8f4swwdiydschg-python3.14-setuptools-dso-2.12.4-dist \
  /nix/store/51mqf7pk9gwz33yql76hvbb7wilyww8z-python3.13-setuptools-dso-2.12.4-dist \
  /nix/store/ipnqiw07i8w1im60g38rn6fp7j2dydsk-python3.13-tilequant-1.2.1 \
  /nix/store/l2rq10iixk9qngmb6hdc7yv1ldawsg83-skytemple-1.8.4 \
  /nix/store/0zg66s0j3nbcb3y5vq0nbh0jb1pxhih1-python3.14-tilequant-1.2.1 \
  /nix/store/i0q53qa55b3l22dg46fjpsv0sxl3r729-skytemple-1.8.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ngzxfk08rl8kgmvwdy4s70dm6bs11d0j-python3.14-setuptools-dso-2.12.4 \
  /nix/store/m5jksf19339b7wabb1xq7962s5gxcwp3-python3.13-setuptools-dso-2.12.4 \
  /nix/store/znjg3y4jv8bszri8imyrxy3j3vsaf9sq-python3.14-setuptools-dso-2.12.4-dist \
  /nix/store/5zvdflviy2z58b1l3a8rrmglglq6ff8d-python3.14-tilequant-1.2.1 \
  /nix/store/vynhmwmxjyqyj71mcd1wmwddjbkijwb8-python3.13-tilequant-1.2.1 \
  /nix/store/akzw8ml3qw9s7bwn4862q6wgalr72dcf-python3.13-tilequant-1.2.1-dist \
  /nix/store/5757hpic29r41swc7c2kvymqfyr2rl0d-python3.14-tilequant-1.2.1-dist \
  /nix/store/yvh9p4ag8qzymfvgc1q5p0hnn1dxdqvg-python3.13-setuptools-dso-2.12.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.setuptools-dso
- python314Packages.setuptools-dso
- python314Packages.tilequant
- python313Packages.tilequant
- skytemple

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.setuptools-dso
- python314Packages.setuptools-dso
- python314Packages.tilequant
- python313Packages.tilequant
- skytemple

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.setuptools-dso
- python313Packages.tilequant
- python314Packages.setuptools-dso
- python314Packages.tilequant
