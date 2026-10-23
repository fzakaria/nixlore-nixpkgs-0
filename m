From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lazr-delegates: 2.1.1 -> 4.0.0
Date: Fri, 23 Oct 2026 14:39:33 +0000
Message-ID: <548254.c6367465891@nixpkgs.nixlore.dev>
In-Reply-To: <548254@nixpkgs.nixlore.dev>
References: <548254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548254#issuecomment-6367465891
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 548254`
Commit: [`f981c0c6ed238f79e1ff876fe150df3e4e0dd80b`](https://github.com/NixOS/nixpkgs/commit/f981c0c6ed238f79e1ff876fe150df3e4e0dd80b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f981c0c6ed238f79e1ff876fe150df3e4e0dd80b..pull/548254/head))
Merge: [`b6c1c066b3ea98d0ec94785ff4aece21d5f6bbe5`](https://github.com/NixOS/nixpkgs/commit/b6c1c066b3ea98d0ec94785ff4aece21d5f6bbe5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39967834089/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mrfihr70hppqi2ghhzwn71c2fg83xjdz-python3.14-mailman-3.3.10 \
  /nix/store/y974c3q0laj5q2jwilsg662wsvcvxz7q-python3.13-lazr-config-3.1 \
  /nix/store/bn7kgq7rhhhbxdaq4ghvwdn5fdzmhayy-python3.14-lazr-config-3.1 \
  /nix/store/jfs9nch0s2ma4zy36sy9dzcxrfwf42cf-python3.14-lazr-delegates-4.0.0 \
  /nix/store/6np110kd88bnrp6bvi5j82dqhsxa41px-python3.13-lazr-config-3.1-dist \
  /nix/store/8rn0yw8cy28fvjrc2m6qzk2za8iy28j4-python3.14-lazr-config-3.1-dist \
  /nix/store/l5v4bmnzwzsmfq0rfad92iw8v89ivxsl-python3.14-mailman-hyperkitty-1.2.1-dist \
  /nix/store/fn7xh30whgffzi9xzl9wkm17a53d1wwp-python3.13-lazr-delegates-4.0.0-dist \
  /nix/store/0npv40qql3f8rw0s4ifn5062y0h07jxr-python3.13-lazr-delegates-4.0.0 \
  /nix/store/ls4krh971wlcgr862399fszqc40wa1fs-python3.14-mailman-hyperkitty-1.2.1 \
  /nix/store/50290yglhw6vml0rv1gw2f964v7yadn1-python3.14-mailman-3.3.10-dist \
  /nix/store/w6diwfjph4dccl7q9j2hfj4kk9vwihgg-python3.14-lazr-delegates-4.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/glj494xyc2i6nav4qhi8rmckf9zi186p-python3.13-lazr-delegates-4.0.0 \
  /nix/store/4zpisfyk3cfnp1z3zspd95z0ffffz5wl-python3.14-mailman-hyperkitty-1.2.1 \
  /nix/store/bvgrc9rzw5xr1h6pfkjgilgklx9csiwl-python3.14-lazr-delegates-4.0.0-dist \
  /nix/store/jd9z7zqx3lg9fs5b5b4ip1rzags5g8yj-python3.14-mailman-3.3.10-dist \
  /nix/store/6f84zlcs11r9gmyi3ywdj38vnzfqh9qm-python3.14-mailman-hyperkitty-1.2.1-dist \
  /nix/store/xjyz86hjmq7xjay1py3l5sa1zys3rq5h-python3.13-lazr-delegates-4.0.0-dist \
  /nix/store/iw1b3d2wbhmh64j69n83dgxlskm6ldpb-python3.14-lazr-config-3.1 \
  /nix/store/raq1cg1152i0rhhpcygccdaby8cb7xj1-python3.14-lazr-delegates-4.0.0 \
  /nix/store/4iyyb11hfzw1hka1gphkmqxsqc3djda4-python3.13-lazr-config-3.1 \
  /nix/store/ar3nmg9z2a8v7k98my6wswbfk8r419y9-python3.14-lazr-config-3.1-dist \
  /nix/store/d9zc2krnbjal3y25m7cznw6r81pdbn5x-python3.13-lazr-config-3.1-dist \
  /nix/store/w5frficvxb398swa2bkp2cg234v4p08c-python3.14-mailman-3.3.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rppnrpqhjfslg41rxz8kz5f3w4rsjfa5-python3.14-lazr-delegates-4.0.0 \
  /nix/store/v1sqnibhssvwbjkv7hgswfk2j6ycbghc-python3.13-lazr-delegates-4.0.0 \
  /nix/store/9fkh6za7q0irlvqypxkdizq1khq8q7pl-python3.14-lazr-delegates-4.0.0-dist \
  /nix/store/jpmax96yyvqbx5b8226nrg1v8nxy6br0-python3.13-lazr-config-3.1-dist \
  /nix/store/4ji3i9gasv198ps0hhklwnwgy5p6rgck-python3.13-lazr-delegates-4.0.0-dist \
  /nix/store/kl139hskl3f5kbdjsa78h1lpsznpc3fs-python3.14-lazr-config-3.1 \
  /nix/store/18g2yzbh36wglqvfd6wbjccmlhwhi63m-python3.13-lazr-config-3.1 \
  /nix/store/q0fx4x5szwlsygpqgarihqji6qynzz8v-python3.14-lazr-config-3.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- mailman (mailmanPackages.mailman)
- mailman-hyperkitty (mailmanPackages.mailman-hyperkitty)
- python314Packages.lazr-config
- python314Packages.lazr-delegates
- python313Packages.lazr-delegates
- python313Packages.lazr-config

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- mailman (mailmanPackages.mailman)
- mailman-hyperkitty (mailmanPackages.mailman-hyperkitty)
- python314Packages.lazr-config
- python314Packages.lazr-delegates
- python313Packages.lazr-delegates
- python313Packages.lazr-config

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.lazr-config
- python313Packages.lazr-delegates
- python314Packages.lazr-config
- python314Packages.lazr-delegates
