From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scanpy: 1.12.1 -> 1.12.2
Date: Mon, 29 Jun 2026 15:35:21 +0000
Message-ID: <536694.c4834294676@nixpkgs.nixlore.dev>
In-Reply-To: <536694@nixpkgs.nixlore.dev>
References: <536694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536694#issuecomment-4834294676
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 536694`
Commit: [`fd64a8182e55e78ab6d301540e48e5a388ef4474`](https://github.com/NixOS/nixpkgs/commit/fd64a8182e55e78ab6d301540e48e5a388ef4474) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fd64a8182e55e78ab6d301540e48e5a388ef4474..pull/536694/head))
Merge: [`3867c0262bfd0e5e00874d38e22e6074e9c8afdb`](https://github.com/NixOS/nixpkgs/commit/3867c0262bfd0e5e00874d38e22e6074e9c8afdb)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28383314220/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/qr0gwvjdq8g44m8hykbw95ws0kc4f01v-python3.14-scanpy-1.12.2-dist \
  /nix/store/60ad7m6znbl4f5vk56341v8hf6rg3xnk-python3.14-scanpy-1.12.2 \
  /nix/store/vv6kq6wq4aydli4jsc1hn9hxf3qc5bv1-python3.13-scanpy-1.12.2 \
  /nix/store/jldlvhybwdyi1icqf5sy9wghdyrnzk5d-python3.13-scverse-misc-0.1.1 \
  /nix/store/wy0rzfiazdxmx78gkvyp0fn6pmf2ndw7-python3.14-scverse-misc-0.1.1 \
  /nix/store/c1m9flibxcpjxd0bly2irql57hjyw66c-python3.13-scanpy-1.12.2-dist \
  /nix/store/nly768qzcrrzc5zivhyl3wyxjdyhr5i2-python3.14-scverse-misc-0.1.1-dist \
  /nix/store/zb8s5r3s1s06hngkhkk8w97ldm8wmbhx-python3.13-scverse-misc-0.1.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/jdn3szk76bsf9gwqld2jq3hsyvx0mh4s-python3.14-scverse-misc-0.1.1-dist \
  /nix/store/yglfkk31v0w1v4vwsgncpzh9q1yfpv7l-python3.13-scverse-misc-0.1.1 \
  /nix/store/si5snjxmg5lh5v7hdl684r7h9aby9466-python3.13-scverse-misc-0.1.1-dist \
  /nix/store/7w7fjrb5p92p6l6mm9kykp2svd9167xf-python3.14-scverse-misc-0.1.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/mcnmqv2w7aylf064s166klfqiihm73mf-python3.14-scverse-misc-0.1.1-dist \
  /nix/store/vf5mbwmiq4dciiqcdmr3xvazbymg120n-python3.13-scverse-misc-0.1.1 \
  /nix/store/m1612bkg0ajaccl8bwa31vv8h6561rqb-python3.13-scverse-misc-0.1.1-dist \
  /nix/store/2lvd8p7cxv23f71i22dp3ksp832825ha-python3.14-scverse-misc-0.1.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/a4kj6iiq853xmg9z27m3ijjwjwdrzmzz-python3.13-scverse-misc-0.1.1 \
  /nix/store/3x4z6yqi9gkc9fh447kz2vhpim177r8s-python3.13-scverse-misc-0.1.1-dist \
  /nix/store/ak0p9909na5cg18jckfhipnpibxm5bf1-python3.14-scverse-misc-0.1.1-dist \
  /nix/store/3xym8p0ii57lb3cvrh5hvm6ak7nnk44m-python3.14-scverse-misc-0.1.1
```
---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- python313Packages.scanpy
- python313Packages.scverse-misc
- python314Packages.scanpy
- python314Packages.scverse-misc

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- python313Packages.scverse-misc
- python314Packages.scverse-misc

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.scverse-misc
- python314Packages.scverse-misc

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.scverse-misc
- python314Packages.scverse-misc
