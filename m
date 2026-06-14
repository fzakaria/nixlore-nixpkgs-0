From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oelint-adv: 9.8.2 -> 9.8.4
Date: Sun, 14 Jun 2026 09:25:39 +0000
Message-ID: <531573.c4701325173@nixpkgs.nixlore.dev>
In-Reply-To: <531573@nixpkgs.nixlore.dev>
References: <531573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531573#issuecomment-4701325173
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531573`
Commit: [`668a960aeb7b04fd9efaf01e1286e85cf74fe7b2`](https://github.com/NixOS/nixpkgs/commit/668a960aeb7b04fd9efaf01e1286e85cf74fe7b2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/668a960aeb7b04fd9efaf01e1286e85cf74fe7b2..pull/531573/head))
Merge: [`cdd4002213ed428ff65b48026189de136f29526a`](https://github.com/NixOS/nixpkgs/commit/cdd4002213ed428ff65b48026189de136f29526a)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27494240084/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7yg2p0rd9b5dfgqkbk7vi060xd7w04kg-bitbake-language-server-0.0.16 \
  /nix/store/dqlh3dynm259rsi4r4f6438r2fz11zsm-oelint-adv-9.8.4-dist \
  /nix/store/q4awi297fip90kqhl1hg46khxkkx1spk-bitbake-language-server-0.0.16-dist \
  /nix/store/vfs59v6l3m13v7vkmdn3mz92l8vlkfgv-oelint-adv-9.8.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ndbpga9xya52h1f9p49sj3ihpbvld2aa-bitbake-language-server-0.0.16-dist \
  /nix/store/15r1g5zhb77mhly7pcbkkvjbwdayij23-oelint-adv-9.8.4 \
  /nix/store/3aqckxa1dxypwpxxnj427yyfw8vp1qws-oelint-adv-9.8.4-dist \
  /nix/store/6f6m4kx05rbc44jwffayjki3srws6dvr-bitbake-language-server-0.0.16
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/fzxm1rkhyz5wll33a0cv4l4hwa68wcf6-oelint-adv-9.8.4 \
  /nix/store/ap91hb5skrs3ybf01zi27xlzv81w1pr9-bitbake-language-server-0.0.16 \
  /nix/store/rmvz6sp46cm41kz7lz2wbj6kv6brcm8p-bitbake-language-server-0.0.16-dist \
  /nix/store/bnp5cw16rjdqwgzbx2adgpwhshg0rlyk-oelint-adv-9.8.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/cx0j8pp6ainm7sfx2xyd52jclxnyim62-oelint-adv-9.8.4-dist \
  /nix/store/kn16kf4gv065hc7yxzrbqhzhmbwda6fl-oelint-adv-9.8.4 \
  /nix/store/7xbyp345h01g356pm983rva24072dvk2-bitbake-language-server-0.0.16 \
  /nix/store/1h7z047xb2a8mc8naz49rs76lfr74k0i-bitbake-language-server-0.0.16-dist
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- bitbake-language-server
- oelint-adv

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- bitbake-language-server
- oelint-adv

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- bitbake-language-server
- oelint-adv

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- bitbake-language-server
- oelint-adv
