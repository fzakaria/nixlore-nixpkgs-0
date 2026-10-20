From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlobject: 3.13.1 -> 3.14.0
Date: Tue, 20 Oct 2026 06:33:57 +0000
Message-ID: <575216.c6284947344@nixpkgs.nixlore.dev>
In-Reply-To: <575216@nixpkgs.nixlore.dev>
References: <575216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575216#issuecomment-6284947344
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575216`
Commit: [`5a9f3fe606d36efd9f65a1f409e29751f37945e3`](https://github.com/NixOS/nixpkgs/commit/5a9f3fe606d36efd9f65a1f409e29751f37945e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a9f3fe606d36efd9f65a1f409e29751f37945e3..pull/575216/head))
Merge: [`3799280a0680c713f5e83a8902ae95f2dedc98bc`](https://github.com/NixOS/nixpkgs/commit/3799280a0680c713f5e83a8902ae95f2dedc98bc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39349478015/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fnmhrxznwm4ndqcd32gdy4nm3xwiwn64-python3.13-sqlobject-3.14.0 \
  /nix/store/zicrf2rc6zq8r6ff48b95s61q2xxkfv5-python3.14-sqlobject-3.14.0 \
  /nix/store/7yizas6fdyfx3y8b0yqm0dx3rwqzfnpc-python3.13-sqlobject-3.14.0-dist \
  /nix/store/1rqck8hn019v8bzjdsxgv2wnmzvnhi3j-python3.14-sqlobject-3.14.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3cmz7pakappn3xklaxvr2mv4022ddq68-python3.14-sqlobject-3.14.0-dist \
  /nix/store/sxm925112i5if6jh35av30y23cv17p7z-python3.14-sqlobject-3.14.0 \
  /nix/store/l4rnxx3w407hf66rz33nszv9i6i97fqp-python3.13-sqlobject-3.14.0 \
  /nix/store/hmw1s9hp6q5fxhk3ar3vw8012yww0dim-python3.13-sqlobject-3.14.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/psm1zwjpfm0ykwzl4a30fkgd6p5pbg5c-python3.14-sqlobject-3.14.0 \
  /nix/store/dhsb16lp1i7y57pzk5jvkdzi9rwr1wgv-python3.13-sqlobject-3.14.0 \
  /nix/store/s0j2qnl8p6ydgjk7lqk3k30jmz8kriba-python3.14-sqlobject-3.14.0-dist \
  /nix/store/7gxxp5mc4cw099qxfp9kwc3201y32ikx-python3.13-sqlobject-3.14.0-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- blink-qt

  :white_check_mark: 2 packages built:

- python313Packages.sqlobject
- python314Packages.sqlobject

---
### `aarch64-linux`

  :x: 1 package failed to build:

- blink-qt

  :white_check_mark: 2 packages built:

- python314Packages.sqlobject
- python313Packages.sqlobject

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.sqlobject
- python314Packages.sqlobject
