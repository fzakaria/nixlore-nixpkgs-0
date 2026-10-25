From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-graphite-exporter: 0.16.0 -> 0.17.0
Date: Sun, 25 Oct 2026 03:36:30 +0000
Message-ID: <540480.c6393023438@nixpkgs.nixlore.dev>
In-Reply-To: <540480@nixpkgs.nixlore.dev>
References: <540480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540480#issuecomment-6393023438
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 540480 --eval local`
Commit: [`e119771b974d6013999f823febf336fa09872c26`](https://github.com/NixOS/nixpkgs/commit/e119771b974d6013999f823febf336fa09872c26) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e119771b974d6013999f823febf336fa09872c26..pull/540480/head))
Merge: [`8b39d57986ca7988d61d10070e824cb1f15bf9e0`](https://github.com/NixOS/nixpkgs/commit/8b39d57986ca7988d61d10070e824cb1f15bf9e0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40157249441/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7j446cbipx8v0j5xal8hpm35jchwjlyw-graphite-exporter-0.17.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6cbb2fnyvl3gvz4ikm162lnr94k5ac3j-graphite-exporter-0.17.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ipnrd3i5h01l1pmjhfdhsqyvwafr31k1-graphite-exporter-0.17.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prometheus-graphite-exporter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prometheus-graphite-exporter

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- prometheus-graphite-exporter
