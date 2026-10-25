From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.persim: 0.3.8 -> 0.4.3
Date: Sun, 25 Oct 2026 10:46:08 +0000
Message-ID: <577774.c6396668037@nixpkgs.nixlore.dev>
In-Reply-To: <577774@nixpkgs.nixlore.dev>
References: <577774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577774#issuecomment-6396668037
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577774`
Commit: [`905501b5ec2deeaa092e0da1d068cad331ba4026`](https://github.com/NixOS/nixpkgs/commit/905501b5ec2deeaa092e0da1d068cad331ba4026) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/905501b5ec2deeaa092e0da1d068cad331ba4026..pull/577774/head))
Merge: [`06136df71c4d2334c254bb057b25623a73ea98cf`](https://github.com/NixOS/nixpkgs/commit/06136df71c4d2334c254bb057b25623a73ea98cf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40181123701/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gm2rd3qr2plr652rqf8pjml75fcmnp87-python3.14-persim-0.4.1 \
  /nix/store/f4x5313lfnkal7cmmh5dvd7lxky8svv6-python3.13-ripser-0.6.15-dist \
  /nix/store/nsr37prpnslrnf4y8nkcravdgm900l5g-python3.13-scikit-tda-1.1.1-dist \
  /nix/store/kzlmnv17rz33q5932qqa9vw6bx2fas8f-python3.14-scikit-tda-1.1.1-dist \
  /nix/store/va2l2wndjhhv38x7zby3zg1xbfnwr4qj-python3.14-scikit-tda-1.1.1 \
  /nix/store/bqlw8jycqs0ryyjvgs119l9w0qam7mr2-python3.14-ripser-0.6.15-dist \
  /nix/store/3y887ipnlbb1qbqd309m41645vbbwgf4-python3.13-persim-0.4.1-dist \
  /nix/store/7via4zxjhqkiamgmk6z5ysgfcd4wjfr4-python3.13-scikit-tda-1.1.1 \
  /nix/store/dyakkl8hdq402xysxq9w666pbjvriby1-python3.13-ripser-0.6.15 \
  /nix/store/qjafj0g3hl0iqrmf9imrq88q7f6xij56-python3.14-persim-0.4.1-dist \
  /nix/store/9r6bfcq4bqbn3gl0x95fbx419j8h89wq-python3.14-ripser-0.6.15 \
  /nix/store/1g1hanmyamyrcxds9ydpkccqv8dd7v63-python3.13-persim-0.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/prz3f50psd9rl2py9rsmqhv5gyswqfn7-python3.14-ripser-0.6.15 \
  /nix/store/ir4s8jpzc10dmdjlbz4r736qvnmy4fqf-python3.13-persim-0.4.1-dist \
  /nix/store/3jfj4dn058hgy1fgz2f937m8b4ai5z14-python3.14-ripser-0.6.15-dist \
  /nix/store/8xv2fvfd5dbwzdmv764zygx70d9iv9cc-python3.13-ripser-0.6.15-dist \
  /nix/store/bfs9zrmb8xbs4nzwrgn97z60y2h1rm7s-python3.13-ripser-0.6.15 \
  /nix/store/6rmd1lpzhhny3dva0sc3kxqiiyk84m2q-python3.14-persim-0.4.1 \
  /nix/store/yhlrmh7gpilzqkdxk5d400dvpvg2rq1y-python3.13-persim-0.4.1 \
  /nix/store/9snaqbdajsp1sxslwgp4i8vkggwgbb3r-python3.14-persim-0.4.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fni9hbhkkrcmbpyrnmh03r9arqr1x4yq-python3.13-ripser-0.6.15 \
  /nix/store/rv2v1f815qjvq0g129kr3rijpk51c61b-python3.14-scikit-tda-1.1.1-dist \
  /nix/store/919c46b4xdm32wrm0fqkpgyccmys76sw-python3.14-ripser-0.6.15 \
  /nix/store/vi3fnzafnzyn4pvd306rwfca12qrs5r3-python3.13-scikit-tda-1.1.1 \
  /nix/store/mz6gpkgq4g0sw621ayg7fkb2rrw6y0b1-python3.13-ripser-0.6.15-dist \
  /nix/store/z5923xi9iixngds86f9hclky3d36haz0-python3.14-persim-0.4.1 \
  /nix/store/icapkymbhj6482xf0q2s9l121216rg2a-python3.14-persim-0.4.1-dist \
  /nix/store/g1ar0xxzq349fpp90sna8r32d9mh4jar-python3.13-persim-0.4.1 \
  /nix/store/fyp3qxr3mgckv5xck6g9f8hh1b4539jf-python3.14-scikit-tda-1.1.1 \
  /nix/store/6nh82546njbhbnpd9my9ji0dzv1vzkwd-python3.13-persim-0.4.1-dist \
  /nix/store/18lzf8pk6x39v93rrwlwgy4cwwcc7kb7-python3.13-scikit-tda-1.1.1-dist \
  /nix/store/ahwppdhzgz31qapr7hxbk7sday5r03nk-python3.14-ripser-0.6.15-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.persim
- python313Packages.ripser
- python314Packages.persim
- python314Packages.ripser
- python313Packages.scikit-tda
- python314Packages.scikit-tda

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.persim
- python313Packages.ripser
- python314Packages.persim
- python314Packages.ripser

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- python313Packages.persim
- python313Packages.ripser
- python313Packages.scikit-tda
- python314Packages.persim
- python314Packages.ripser
- python314Packages.scikit-tda
