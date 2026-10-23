From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fronius-modbus: 0.2.0 -> 0.4.0
Date: Fri, 23 Oct 2026 01:19:55 +0000
Message-ID: <560371.c6355072364@nixpkgs.nixlore.dev>
In-Reply-To: <560371@nixpkgs.nixlore.dev>
References: <560371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560371#issuecomment-6355072364
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 560371`
Commit: [`e7aa211374f0be99bd3474b90ef552f00fc6e806`](https://github.com/NixOS/nixpkgs/commit/e7aa211374f0be99bd3474b90ef552f00fc6e806) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e7aa211374f0be99bd3474b90ef552f00fc6e806..pull/560371/head))
Merge: [`79b0e30e5b47548574693ad59ca44a7ed95f441c`](https://github.com/NixOS/nixpkgs/commit/79b0e30e5b47548574693ad59ca44a7ed95f441c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39882988721/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gyaq668pzk0z3fbskach4nbyz019l60w-python3.13-fronius-modbus-0.3.0 \
  /nix/store/y6b26m6m992lfr9ifh1kck1q2wp3q5va-python3.14-fronius-modbus-0.3.0-dist \
  /nix/store/i2mvph8vw7azy2nz3gdmakmq5p6mnl3m-python3.14-fronius-modbus-0.3.0 \
  /nix/store/wp5xpz64ydwzp9yw3ssv4qvl7gqgbhhg-python3.13-fronius-modbus-0.3.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jlnhggsilnbw1cg4qmh7bvrhv3azsijv-python3.14-fronius-modbus-0.3.0 \
  /nix/store/nq7kr8fz11rbplf1rhwai4ga5f2lkiv3-python3.13-fronius-modbus-0.3.0 \
  /nix/store/nzxzvs7s1kdpf2vvgv2h9caf7f1lgpwc-python3.13-fronius-modbus-0.3.0-dist \
  /nix/store/ywlrwcq4a9i9zg21pvy5mpq878cvyihy-python3.14-fronius-modbus-0.3.0-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.fronius

  :white_check_mark: 2 packages built:

- python313Packages.fronius-modbus
- python314Packages.fronius-modbus

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.fronius

  :white_check_mark: 2 packages built:

- python313Packages.fronius-modbus
- python314Packages.fronius-modbus

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
