From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtoxcore: 0.2.24 -> 0.2.25
Date: Mon, 16 Nov 2026 23:32:46 +0000
Message-ID: <588768.c6932624121@nixpkgs.nixlore.dev>
In-Reply-To: <588768@nixpkgs.nixlore.dev>
References: <588768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588768#issuecomment-6932624121
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588768`
Commit: [`1583cf1a23610a0b69b35ab72c81b70ea7a57518`](https://github.com/NixOS/nixpkgs/commit/1583cf1a23610a0b69b35ab72c81b70ea7a57518) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1583cf1a23610a0b69b35ab72c81b70ea7a57518..pull/588768/head))
Merge: [`f898d9c26255f372aba8f5519e663bc0a3c6b29a`](https://github.com/NixOS/nixpkgs/commit/f898d9c26255f372aba8f5519e663bc0a3c6b29a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43978880069/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yycinhzwv5zk0s61clpva0gb6256mcak-toxvpn-0-unstable-2026-11-01 \
  /nix/store/kmh6vm5m7s0xdhggfaxs4gq2j1cmbknh-toxic-0.16.3 \
  /nix/store/hq4k316j0qgyj6xhja3pfbbp8hlpvg1b-ratox-0.4.20180303 \
  /nix/store/dkqx1xkgi6vk4ma98mg7l2qvgbwghr0s-qtox-1.18.6 \
  /nix/store/ifh9990yya68fa4dxhzp0z71l6i7h14i-tuntox-0.0.10.1-unstable-2025-08-27 \
  /nix/store/0c3fad21wvrav4fwbxcfqqbr6g72lg7p-libtoxcore-0.2.25 \
  /nix/store/pwi0vl4sd5fjfjpg10b9qssf7n57x20b-utox-0.18.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0idcihl7mhaxf8a1krcj8ja910af4ljc-toxvpn-0-unstable-2026-11-01 \
  /nix/store/8ip1akp1rm5ch8yg6rhdn97zx157lwvf-qtox-1.18.6 \
  /nix/store/ydc1fgcsjxmd6r6zx8q8n61gdr5l3wp9-toxic-0.16.3 \
  /nix/store/3n7xnzh2dqzvhjnsryq60yq1dk2cij22-utox-0.18.1 \
  /nix/store/cqnp8ssdvqskq4vky50vmqys8cf2148m-libtoxcore-0.2.25 \
  /nix/store/19rvxniprnjg3i6fjm92xznakh56m90p-ratox-0.4.20180303 \
  /nix/store/pxj25r1sc3k2f08vgnzlgm72nh2r6p4c-tuntox-0.0.10.1-unstable-2025-08-27
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a2y7lknpi1ybywspr7w4r0zh99xdml74-libtoxcore-0.2.25 \
  /nix/store/kh3p7qggz3my07l2aakdih69k2zr4981-tuntox-0.0.10.1-unstable-2025-08-27
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- libtoxcore
- ratox
- toxvpn
- tuntox
- toxic
- utox
- qtox

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- libtoxcore
- ratox
- toxvpn
- tuntox
- toxic
- utox
- qtox

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- toxvpn

  :white_check_mark: 2 packages built:

- libtoxcore
- tuntox
