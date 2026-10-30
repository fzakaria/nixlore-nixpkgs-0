From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.testrail-api: 1.13.6 -> 1.14.0
Date: Fri, 30 Oct 2026 09:14:29 +0000
Message-ID: <579577.c6519239651@nixpkgs.nixlore.dev>
In-Reply-To: <579577@nixpkgs.nixlore.dev>
References: <579577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579577#issuecomment-6519239651
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579577`
Commit: [`cf3b0c9eab688e0de73d082ee99baaee87ed2e30`](https://github.com/NixOS/nixpkgs/commit/cf3b0c9eab688e0de73d082ee99baaee87ed2e30) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cf3b0c9eab688e0de73d082ee99baaee87ed2e30..pull/579577/head))
Merge: [`01a54a5cbfd588cba3bec53193b373883e400b6b`](https://github.com/NixOS/nixpkgs/commit/01a54a5cbfd588cba3bec53193b373883e400b6b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41030584030/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m8zwpf39h9jgv4w71nj6cll9d2fvs74l-python3.14-testrail-api-1.14.0-dist \
  /nix/store/igcldm5yq3vlhjgxm3vlm79662nkp1bq-python3.13-pytest-pytestrail-0.10.5 \
  /nix/store/jddhad09cq3ljx852il1k5d922qgvggw-python3.14-testrail-api-1.14.0 \
  /nix/store/53fj6iv78yag3nbmhxwbgbwdbn731yf8-python3.14-pytest-pytestrail-0.10.5-dist \
  /nix/store/s4j93x1c33k8vb8j53k3470sj6yrg767-python3.13-pytest-pytestrail-0.10.5-dist \
  /nix/store/wxkjlr23ckg3j97ja7qr1y9xk2gmmfhx-python3.14-pytest-pytestrail-0.10.5 \
  /nix/store/nmbmgqx3birazwc27a2s0gpwlhhi73v7-python3.13-testrail-api-1.14.0 \
  /nix/store/30p11w6ca61052pd4zwmllpa8bwp4hqg-python3.13-testrail-api-1.14.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7a4aid26srkbvp8cmx03yjpm171fmi2z-python3.14-pytest-pytestrail-0.10.5-dist \
  /nix/store/zz3chccndqzxyy19qs08ay0m1ksl0j28-python3.14-testrail-api-1.14.0-dist \
  /nix/store/fyhz3vnsani66wm6gbh5vj30xg31kvmz-python3.13-testrail-api-1.14.0-dist \
  /nix/store/g75xzflc29m2whix46n36my5k8ccak2l-python3.14-pytest-pytestrail-0.10.5 \
  /nix/store/n9d0yq57nwjiajv8lvbyligkc56vra6k-python3.13-testrail-api-1.14.0 \
  /nix/store/pkky33j3navq081587xrm2i5lqcvzvcy-python3.14-testrail-api-1.14.0 \
  /nix/store/6wjxgvavylisi6jwc9nad7c1w7rlxy28-python3.13-pytest-pytestrail-0.10.5 \
  /nix/store/4w9l0hrs31ny8m14jaawgy9rg3hy1rp5-python3.13-pytest-pytestrail-0.10.5-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8wa4r0rc16s4p1cpkngqr76yhz6a3hrx-python3.14-testrail-api-1.14.0 \
  /nix/store/v5x6wgbv260pd4yhb8j2z8zi2q018j0w-python3.13-pytest-pytestrail-0.10.5-dist \
  /nix/store/iml28hgv6inns4n4s1nsc8nf7vmfwc4y-python3.13-testrail-api-1.14.0 \
  /nix/store/hym14bprxs23af8ja20ba6iiqa08rn5w-python3.14-pytest-pytestrail-0.10.5 \
  /nix/store/13z33b140z6w94xsbhrnvglh3p7hsjmd-python3.14-pytest-pytestrail-0.10.5-dist \
  /nix/store/w4f8nn5cw9h4fr6x4072i2m9mqk32v61-python3.14-testrail-api-1.14.0-dist \
  /nix/store/bm4wy473rjl3l3fashndvs99r7v2s116-python3.13-testrail-api-1.14.0-dist \
  /nix/store/r0pnnhjv2ffjzpf673v2cljg806wysxx-python3.13-pytest-pytestrail-0.10.5
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.testrail-api
- python313Packages.pytest-pytestrail
- python314Packages.testrail-api
- python314Packages.pytest-pytestrail

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.pytest-pytestrail
- python314Packages.testrail-api
- python313Packages.testrail-api
- python313Packages.pytest-pytestrail

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.pytest-pytestrail
- python313Packages.testrail-api
- python314Packages.pytest-pytestrail
- python314Packages.testrail-api
