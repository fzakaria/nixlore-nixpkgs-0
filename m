From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.appimage: 1.2.0 -> 2.0.1
Date: Sun, 25 Oct 2026 15:58:47 +0000
Message-ID: <516933.c6399847903@nixpkgs.nixlore.dev>
In-Reply-To: <516933@nixpkgs.nixlore.dev>
References: <516933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516933#issuecomment-6399847903
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 516933`
Commit: [`54baa0186ff8dd04caa2d3fdfa45cb621646d658`](https://github.com/NixOS/nixpkgs/commit/54baa0186ff8dd04caa2d3fdfa45cb621646d658) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/54baa0186ff8dd04caa2d3fdfa45cb621646d658..pull/516933/head))
Merge: [`75c9f5e3b467221274c52339ffe10c425d9534e4`](https://github.com/NixOS/nixpkgs/commit/75c9f5e3b467221274c52339ffe10c425d9534e4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40208723154/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sjrmffs3ih383k2pclgr8vlx04rw5n3a-ssh-mitm-6.0.1-dist \
  /nix/store/hzxxgf17fzyll8fr95hljbcvzm87xviq-python3.13-appimage-2.0.1-dist \
  /nix/store/a928y55k56bqh24abysr89j46s5jjd90-python3.14-appimage-2.0.1-dist \
  /nix/store/yzyha55rvnjx3vnyxzsa270xwb2yjkv4-python3.14-appimage-2.0.1 \
  /nix/store/h2zsbjkrpbhxs0l7zpa1jm3g1nlsjvwg-ssh-mitm-6.0.1 \
  /nix/store/wsrirl57nd81rbc5nmnwq68imgmawj6b-python3.13-appimage-2.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/105wy9vqmz0j6lr2nd8zjw06nsdahdsv-python3.14-appimage-2.0.1 \
  /nix/store/5v4dgqrq0h64d5ypmfx0r7511427rjqg-python3.13-appimage-2.0.1-dist \
  /nix/store/l9yc0jg9yx6kp34i3m99l1b3ik4y52v6-python3.14-appimage-2.0.1-dist \
  /nix/store/mvsnrvx77jikc4zv1xw7nm2dpriwwb09-python3.13-appimage-2.0.1 \
  /nix/store/crr7x153ircmh6707lgfrdjami8yvb8m-ssh-mitm-6.0.1 \
  /nix/store/rbqxs7xbn9cicdchk3nwqs5pq4s15v7z-ssh-mitm-6.0.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3jxmlaqnpf5h2zmv979ff3lc3hk1cxy6-python3.13-appimage-2.0.1-dist \
  /nix/store/pzm2946x6cb1h6vi3l44np6rbk9lpm4n-python3.14-appimage-2.0.1-dist \
  /nix/store/mfjrj7qivvsa10w49frgpz51hrahlfzq-python3.13-appimage-2.0.1 \
  /nix/store/3cjiqdyhz680awy7gdmwisyyym7qdgji-python3.14-appimage-2.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.appimage
- python314Packages.appimage
- ssh-mitm

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.appimage
- python314Packages.appimage
- ssh-mitm

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 1 package marked as broken and skipped:

- ssh-mitm

  :white_check_mark: 2 packages built:

- python313Packages.appimage
- python314Packages.appimage
