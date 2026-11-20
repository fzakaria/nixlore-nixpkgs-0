From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-pihole-exporter: 1.3.1 -> 1.4.0
Date: Fri, 20 Nov 2026 22:28:06 +0000
Message-ID: <590585.c7052147447@nixpkgs.nixlore.dev>
In-Reply-To: <590585@nixpkgs.nixlore.dev>
References: <590585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590585#issuecomment-7052147447
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590585`
Commit: [`dbfdd2e0d4276a58109dbf228b61d5134e6ef485`](https://github.com/NixOS/nixpkgs/commit/dbfdd2e0d4276a58109dbf228b61d5134e6ef485) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dbfdd2e0d4276a58109dbf228b61d5134e6ef485..pull/590585/head))
Merge: [`d1e5848a6291addc1230346abe62bba6c0d832e0`](https://github.com/NixOS/nixpkgs/commit/d1e5848a6291addc1230346abe62bba6c0d832e0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44827318796/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/scq9hgc1f6pvkckz1y8aq6fw41shzyhw-pihole-exporter-1.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/11mwd768y3fdrhq8yl1lp8lgkv7rwg1h-pihole-exporter-1.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prometheus-pihole-exporter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prometheus-pihole-exporter

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- prometheus-pihole-exporter
