From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikit-rf: 1.9.0 -> 2.1.0
Date: Sat, 31 Oct 2026 11:07:36 +0000
Message-ID: <496670.c6542594788@nixpkgs.nixlore.dev>
In-Reply-To: <496670@nixpkgs.nixlore.dev>
References: <496670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496670#issuecomment-6542594788
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 496670`
Commit: [`4efd6596e9ff3a3fb4a0f49b06aa2442c9444b2c`](https://github.com/NixOS/nixpkgs/commit/4efd6596e9ff3a3fb4a0f49b06aa2442c9444b2c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4efd6596e9ff3a3fb4a0f49b06aa2442c9444b2c..pull/496670/head))
Merge: [`16595522b9e1ffba5082881e08f92d792bac9c80`](https://github.com/NixOS/nixpkgs/commit/16595522b9e1ffba5082881e08f92d792bac9c80)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41192753911/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/94x061gfh7d2nzr8sm4z94cd5i61z124-python3.14-scikit-rf-2.1.0-dist \
  /nix/store/2cnk37589p5gh1liw19chyd8w607xma0-python3.13-scikit-rf-2.1.0 \
  /nix/store/j99igfvabwfcfxmj1ka7q7mjsyjrz67h-python3.14-scikit-rf-2.1.0 \
  /nix/store/i1k1rlpjghwgiqjqqp5g7fda6gwz7ahw-python3.13-dmt-core-2.1.0 \
  /nix/store/b01787ngf3j37r3m35lyihk65bajb1p9-python3.13-dmt-core-2.1.0-dist \
  /nix/store/8h4w68s3mjl8qjdw7k0g1pfpvzzgac6n-python3.13-scikit-rf-2.1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z8jcbxr7ijy1kalgrn6v0ijafw0w0s9c-python3.14-scikit-rf-2.1.0 \
  /nix/store/35iwna9wlzdlk1cg8d6r4l83srhgs5sg-python3.13-dmt-core-2.1.0-dist \
  /nix/store/izmk4zcyg7zdb6k39b5p8ilifysrjvc0-python3.13-scikit-rf-2.1.0-dist \
  /nix/store/628plkfswki56dk5hzgbqvjrnx6mskk2-python3.14-scikit-rf-2.1.0-dist \
  /nix/store/1bbgxkha8dz39hin60zc47i776291s38-python3.13-scikit-rf-2.1.0 \
  /nix/store/40ln9j1gbd60pf50bcw0vzmy7s0fg03v-python3.13-dmt-core-2.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c0vnr3cyh465f138kaqqz39m11f1pl8x-python3.13-dmt-core-2.1.0 \
  /nix/store/b8izb59sv40lr5a68csgk87hbw8nlbzf-python3.13-scikit-rf-2.1.0 \
  /nix/store/0mg6ry9srzhs3l42qzgr7g86h7qh98ig-python3.13-scikit-rf-2.1.0-dist \
  /nix/store/1s6d99s1jvyvh5xbrbgk7dx43l6pxpxd-python3.14-scikit-rf-2.1.0-dist \
  /nix/store/yds119dxi0c2y2w4hk1a1m8bsbvmmq14-python3.13-dmt-core-2.1.0-dist \
  /nix/store/0nzvwfizjg7538j8axrgcszgbq23s1vc-python3.14-scikit-rf-2.1.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- python314Packages.dmt-core

  :white_check_mark: 3 packages built:

- python313Packages.scikit-rf
- python314Packages.scikit-rf
- python313Packages.dmt-core

---
### `aarch64-linux`

  :x: 1 package failed to build:

- python314Packages.dmt-core

  :white_check_mark: 3 packages built:

- python313Packages.scikit-rf
- python314Packages.scikit-rf
- python313Packages.dmt-core

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- python314Packages.dmt-core

  :white_check_mark: 3 packages built:

- python313Packages.dmt-core
- python313Packages.scikit-rf
- python314Packages.scikit-rf
