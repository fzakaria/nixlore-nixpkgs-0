From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: 1.161.0 -> 1.163.0
Date: Mon, 16 Nov 2026 09:23:20 +0000
Message-ID: <588796.c6912453881@nixpkgs.nixlore.dev>
In-Reply-To: <588796@nixpkgs.nixlore.dev>
References: <588796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588796#issuecomment-6912453881
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`e7c69ec`](https://github.com/Defelo/nixpkgs-review-gha/commit/e7c69ecc5bc2c7746b6b9d374d53de12f0f3e254))

Command: `nixpkgs-review pr 588796`
Commit: [`98c200bb09917bfbe5436dce01de1eb72e4e786f`](https://github.com/NixOS/nixpkgs/commit/98c200bb09917bfbe5436dce01de1eb72e4e786f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/98c200bb09917bfbe5436dce01de1eb72e4e786f..pull/588796/head))
Merge: [`49f8f91caeb0a07cef819b02346105d07ca75699`](https://github.com/NixOS/nixpkgs/commit/49f8f91caeb0a07cef819b02346105d07ca75699)

Triggered by @pineapplehunter (8869894)
Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/43820971113/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/5j69d3sbdp9rdsvg7fvjqn3bqzskzfkj-circt-1.163.0 \
  /nix/store/a0nh7kasrmmvzaj2yn0ivjpzgjaiaihv-circt-1.163.0-lib \
  /nix/store/wkqch6hp8c3bhgrycaniai299l4qy6sa-circt-1.163.0-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/z3cq2vqb1qhsnk5iapmzsly34iy7nws1-circt-1.163.0 \
  /nix/store/qsl04vrdm7anqf1fwviwjpc3gyrrwh3z-circt-1.163.0-dev \
  /nix/store/rrfvifcq7xlwidvd8rswswg6rnrflxd9-circt-1.163.0-lib
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/kksqlz7j9birvnx89lqakzh7da9symbb-circt-1.163.0-lib \
  /nix/store/kvlanksyhhh45vz0x14qbrang1gxkj05-circt-1.163.0 \
  /nix/store/2f1xv5lk8jqgggsd98nvya4q10sl8cms-circt-1.163.0-dev
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- circt

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- circt

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- circt
