From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gekko: 1.3.2 -> 1.3.3
Date: Sat, 24 Oct 2026 23:17:07 +0000
Message-ID: <578194.c6390778777@nixpkgs.nixlore.dev>
In-Reply-To: <578194@nixpkgs.nixlore.dev>
References: <578194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578194#issuecomment-6390778777
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578194`
Commit: [`bcb4cf476bc818dc84cc59c84043e67e38c8bb76`](https://github.com/NixOS/nixpkgs/commit/bcb4cf476bc818dc84cc59c84043e67e38c8bb76) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bcb4cf476bc818dc84cc59c84043e67e38c8bb76..pull/578194/head))
Merge: [`1a32b7ca7e8d7864b6c09f064db72489b3c8bbe9`](https://github.com/NixOS/nixpkgs/commit/1a32b7ca7e8d7864b6c09f064db72489b3c8bbe9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40141716670/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mwd7bcw04d8w4hhp07wbbp2qgx5jq5jq-python3.14-gekko-1.3.3-dist \
  /nix/store/gslx9ys0261frj14yac4lvq9k3k1hwk9-python3.13-gekko-1.3.3 \
  /nix/store/ip8mhxkacbfgpkhisr7gw288gh6w9njv-python3.13-gekko-1.3.3-dist \
  /nix/store/p4pbzjks1qai005cwlxbm4gkpdypj5p5-python3.14-gekko-1.3.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/in3mqjq25vdr74nk84xdzs651irlp55s-python3.14-gekko-1.3.3-dist \
  /nix/store/fyyi1jvwi5ik398khj2m27mbv38d03n5-python3.13-gekko-1.3.3-dist \
  /nix/store/05c3cfnfjvc317xm5qgg25il9k5zlpga-python3.14-gekko-1.3.3 \
  /nix/store/j3g92rxvv6rrpq67adgvyljsgf8vi4xq-python3.13-gekko-1.3.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fvkykfd5v1xqak9sr5my000qxhh0i1x9-python3.14-gekko-1.3.3-dist \
  /nix/store/5p5bfzgc194sab1c4xjfglklc4mrfga0-python3.14-gekko-1.3.3 \
  /nix/store/w364ss14j0id58yi2pnyy3nrhynmbn4y-python3.13-gekko-1.3.3-dist \
  /nix/store/b0ppxcfy1dikpcq2hvyv6bx0b63dhakw-python3.13-gekko-1.3.3
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.gekko
- python314Packages.gekko

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.gekko
- python313Packages.gekko

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.gekko
- python314Packages.gekko
