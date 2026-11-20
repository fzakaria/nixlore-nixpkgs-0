From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xgrammar: 0.2.8 -> 0.2.9
Date: Fri, 20 Nov 2026 23:47:40 +0000
Message-ID: <590729.c7053487051@nixpkgs.nixlore.dev>
In-Reply-To: <590729@nixpkgs.nixlore.dev>
References: <590729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590729#issuecomment-7053487051
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590729`
Commit: [`d17dc373e68df15a008d63662ce95bab997534fc`](https://github.com/NixOS/nixpkgs/commit/d17dc373e68df15a008d63662ce95bab997534fc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d17dc373e68df15a008d63662ce95bab997534fc..pull/590729/head))
Merge: [`c56f87fda96c7465052d3d2e22e38bbca860ae8e`](https://github.com/NixOS/nixpkgs/commit/c56f87fda96c7465052d3d2e22e38bbca860ae8e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44818916594/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/svjmny85cdazycmvrc3bkdmxmiig5krh-python3.13-vllm-0.34.0 \
  /nix/store/krbnmg7w82yk2l8z2529djqcb9c2f5hg-python3.13-kserve-0.21.0 \
  /nix/store/advk9i7y6a4vbq9hmd61kkda5fd7zd0p-python3.13-vllm-0.34.0 \
  /nix/store/ds11aq8fciwb5cqcx3ssmd1wqqv47y8g-python3.13-xgrammar-0.2.9-dist \
  /nix/store/ljz75srrsh8j3p1gkbff65qaxxz90237-python3.13-vllm-0.34.0-dist \
  /nix/store/96maqchla2gkk9sl5w3a98hq86qy5cfc-python3.14-xgrammar-0.2.9 \
  /nix/store/f6xxgg1lnan0rfm5j43dmkj1d6rw10a9-python3.14-xgrammar-0.2.9-dist \
  /nix/store/0j4g05lqd4hlda85gs6wb1sb8gi6d18x-python3.13-vllm-0.34.0-dist \
  /nix/store/i2dca0sr8bz1z7b733ip2kdc7ykf9zzw-python3.13-kserve-0.21.0-dist \
  /nix/store/c3fz26z1h8rr9mwcjr5z2j0rdbzxibzw-python3.13-xgrammar-0.2.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d5q95w39mv2z4lyas484kz5r3pzgsfga-python3.14-xgrammar-0.2.9-dist \
  /nix/store/0fmmscxjp8afv4rz1cvmf2ly2kh1h154-python3.14-xgrammar-0.2.9 \
  /nix/store/f27dx45h3wpj8irjy2mxdbpacz34nlf5-python3.13-xgrammar-0.2.9 \
  /nix/store/ldl1nlm6hwvd6phqc88l7p3m5cd27i29-python3.13-xgrammar-0.2.9-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s173j6k136pqhbljn2zvvsaf66gnnj0w-python3.14-xgrammar-0.2.9 \
  /nix/store/1ir2bdw4r0g5f6m4niwc6wa7m0pyskj7-python3.13-xgrammar-0.2.9-dist \
  /nix/store/0bndw4hyyisggvgfb9h11v193hcx5g98-python3.14-xgrammar-0.2.9-dist \
  /nix/store/kccxgyq8ka1ibc1vj9qrslbz5qplay26-python3.13-xgrammar-0.2.9
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- python313Packages.torchrl

  :white_check_mark: 5 packages built:

- python313Packages.vllm
- python313Packages.xgrammar
- python313Packages.kserve
- vllm
- python314Packages.xgrammar

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.xgrammar
- python314Packages.xgrammar

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.xgrammar
- python314Packages.xgrammar
