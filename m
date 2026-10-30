From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-mysqld-exporter: 0.20.0 -> 0.21.0
Date: Fri, 30 Oct 2026 13:58:50 +0000
Message-ID: <577691.c6524604509@nixpkgs.nixlore.dev>
In-Reply-To: <577691@nixpkgs.nixlore.dev>
References: <577691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577691#issuecomment-6524604509
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 577691`
Commit: [`113c8d8e5b9c9fc1a74eff5447f7957b772801ac`](https://github.com/NixOS/nixpkgs/commit/113c8d8e5b9c9fc1a74eff5447f7957b772801ac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/113c8d8e5b9c9fc1a74eff5447f7957b772801ac..pull/577691/head))
Merge: [`a168987dbead490a774a77dd1b828c8c0ed5c40d`](https://github.com/NixOS/nixpkgs/commit/a168987dbead490a774a77dd1b828c8c0ed5c40d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41067111069/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b9w18ciwdcr44ynwrrlpswh3mqbw40mj-mysqld_exporter-0.21.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8gzss7grgkk5z5b3fcvq3g2ss9vq7pn3-mysqld_exporter-0.21.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prometheus-mysqld-exporter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prometheus-mysqld-exporter

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- prometheus-mysqld-exporter
