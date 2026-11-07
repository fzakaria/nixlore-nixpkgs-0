From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.arxiv: 4.0.1 -> 4.0.2
Date: Sat, 07 Nov 2026 07:03:52 +0000
Message-ID: <584264.c6703695945@nixpkgs.nixlore.dev>
In-Reply-To: <584264@nixpkgs.nixlore.dev>
References: <584264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584264#issuecomment-6703695945
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584264`
Commit: [`888fb1014e64af10f9838cee8cec18b5688c0e16`](https://github.com/NixOS/nixpkgs/commit/888fb1014e64af10f9838cee8cec18b5688c0e16) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/888fb1014e64af10f9838cee8cec18b5688c0e16..pull/584264/head))
Merge: [`7172d10507008c4b2b01fd6876a8e0b3d9a24824`](https://github.com/NixOS/nixpkgs/commit/7172d10507008c4b2b01fd6876a8e0b3d9a24824)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42349274555/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3nvx6xym8pbm057srcxzw82alc38gkys-python3.14-papis-0.16.0-dist \
  /nix/store/l7bf3nnb831mrcivzzb41641y0mxbixn-python3.14-papis-0.16.0 \
  /nix/store/jzj7fqlvdvpb28c6q3ld36qj0h4kisc4-python3.13-papis-0.16.0-dist \
  /nix/store/c58g5b4v5mk7gmldaxigyn6zx386kmxf-python3.13-papis-0.16.0 \
  /nix/store/rmqpikw4myy72srvam8zjvdhzmx9m47s-python3.13-arxiv-4.0.2-dist \
  /nix/store/byns3zqi8vr1spxvbfgf7a3ih0nxz2ny-python3.13-arxiv-4.0.2 \
  /nix/store/906612xkrd9iz5gs26mbbl8hk1j3c97m-python3.14-arxiv-4.0.2-dist \
  /nix/store/4b3sc11n66gy5vfcwy5k3sgkkb879hak-python3.14-papis-0.16.0-dist \
  /nix/store/j806fj1nbiaa85jv5xblgr6m4bm80mlh-python3.14-arxiv-4.0.2 \
  /nix/store/r5c1bapmxdzv2gsi14qsdz7qb9pyd9nh-python3.14-papis-0.16.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7mvksxljpsmbk39hh7ch8nhk7wad3prx-python3.13-papis-0.16.0-dist \
  /nix/store/bpwq6m8r6674493s56jmphjcjm97k0mn-python3.14-papis-0.16.0 \
  /nix/store/i3arnnlc13987v658s5wqka5v7hf48xy-python3.13-arxiv-4.0.2 \
  /nix/store/bxf38khwdamqw5mz30zmspf95n10n7ca-python3.13-arxiv-4.0.2-dist \
  /nix/store/rxy49r1ynwmgl9k8n6r5k3wd9yhsfjak-python3.14-arxiv-4.0.2 \
  /nix/store/sg9p5kxrfjcj3ahy17w5mbkz7swxz520-python3.14-papis-0.16.0 \
  /nix/store/4qhj9sn4wgqgiz7jbshksflngkvx7x18-python3.14-papis-0.16.0-dist \
  /nix/store/9zd7wqmn2r2vmdgbra7a3njjji27m37w-python3.14-papis-0.16.0-dist \
  /nix/store/r1znr0f85qmw7kgvm32p28lnqbjvnf1f-python3.13-papis-0.16.0 \
  /nix/store/bxaary4hkz0gbiayvvng96hxkaqil8ir-python3.14-arxiv-4.0.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dr7wwqdy4q9v95r5m84sqls1a4p6gcf8-python3.14-papis-0.16.0-dist \
  /nix/store/hbkrry0jp7x4zcfp8v2qpc44k3lglg02-python3.13-arxiv-4.0.2-dist \
  /nix/store/m9jdcs89910wnalz50bx08mp37cq3fq3-python3.14-papis-0.16.0-dist \
  /nix/store/r7mxq3my9nxkbwr1qrm1clnhn4jvbf4n-python3.14-arxiv-4.0.2 \
  /nix/store/d0m1pkn3bsq2mv2m7qzakca2wqd9k9rl-python3.14-papis-0.16.0 \
  /nix/store/x7h4hi8fncxqhgk4c7wyxz3fwxyh3i1j-python3.14-papis-0.16.0 \
  /nix/store/1qnc92yqc6w54nwfgvlkl1qgghg937wa-python3.14-arxiv-4.0.2-dist \
  /nix/store/vf21iwcirr9w3a78n0r8z6w7kkd1hzh5-python3.13-papis-0.16.0-dist \
  /nix/store/yddprpfg3yqqqjw2h6zx7ri1f12cjrgg-python3.13-arxiv-4.0.2 \
  /nix/store/kljjakvzmbwkghkzy35ldxjsjad5jipv-python3.13-papis-0.16.0
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.arxiv
- python314Packages.arxiv
- python314Packages.papis
- python313Packages.papis
- papis

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.arxiv
- python314Packages.arxiv
- papis
- python314Packages.papis
- python313Packages.papis

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- papis
- python313Packages.arxiv
- python313Packages.papis
- python314Packages.arxiv
- python314Packages.papis
