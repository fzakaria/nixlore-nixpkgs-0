From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-nest-sdm: 9.2.1 -> 9.2.3
Date: Sun, 29 Nov 2026 23:42:08 +0000
Message-ID: <595262.c7264659975@nixpkgs.nixlore.dev>
In-Reply-To: <595262@nixpkgs.nixlore.dev>
References: <595262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595262#issuecomment-7264659975
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595262`
Commit: [`db61020b4d719bca92fe8529a733d0119ad23805`](https://github.com/NixOS/nixpkgs/commit/db61020b4d719bca92fe8529a733d0119ad23805) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/db61020b4d719bca92fe8529a733d0119ad23805..pull/595262/head))
Merge: [`b3ca4629e5cf12646012211f3c3b5cfc375b74ac`](https://github.com/NixOS/nixpkgs/commit/b3ca4629e5cf12646012211f3c3b5cfc375b74ac)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46324239739/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lkbqmcmapfpxfpf23qf0m688pwvns2bm-python3.13-google-nest-sdm-9.2.3-dist \
  /nix/store/ab7m9q12m5m4sk24cfjpcl3l980r26fw-python3.14-google-nest-sdm-9.2.3-dist \
  /nix/store/pg3ayihy92aqb700q9b6ri3yj04zp3xl-homeassistant-test-nest-2026.11.3 \
  /nix/store/yap17954cya63d0dj8k755rinzv7l7rk-python3.14-google-nest-sdm-9.2.3 \
  /nix/store/49w2svhadvkx5yqm8gyw666q2w3p7x10-python3.13-google-nest-sdm-9.2.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4z3kp0nnzh65sbmc6cjjk7lj6fc83cb6-python3.13-google-nest-sdm-9.2.3 \
  /nix/store/xa7qmjmk5ls1pj6vdb5n9ibf77cm47h5-homeassistant-test-nest-2026.11.3 \
  /nix/store/s93srcvvj84y99qh3gcf6jnpnxhfxb3w-python3.13-google-nest-sdm-9.2.3-dist \
  /nix/store/z2p1xp17qsflkb10wl8wzv15l8wiw1vx-python3.14-google-nest-sdm-9.2.3-dist \
  /nix/store/z2zcigc5m0v6gcfrwy8hr76k764qb494-python3.14-google-nest-sdm-9.2.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/403flipfgmkqqp5haq9c0rdgm0f8i2p9-python3.13-google-nest-sdm-9.2.3-dist \
  /nix/store/mymxbggqlfh9xs6sll1x1wldl5zssdhg-python3.14-google-nest-sdm-9.2.3 \
  /nix/store/syfwdzi9kvd0h3js8dh6vgmq9xfyw2qa-python3.13-google-nest-sdm-9.2.3 \
  /nix/store/kyi7lvi3ciyd7snfjv7inv6nb5mddmsh-python3.14-google-nest-sdm-9.2.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.google-nest-sdm
- python314Packages.google-nest-sdm
- tests.home-assistant-components.nest

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.google-nest-sdm
- python314Packages.google-nest-sdm
- tests.home-assistant-components.nest

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.google-nest-sdm
- python314Packages.google-nest-sdm
