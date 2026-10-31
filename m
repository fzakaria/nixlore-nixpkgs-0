From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-frr-exporter: 1.10.0 -> 1.12.0
Date: Sat, 31 Oct 2026 11:01:43 +0000
Message-ID: <497218.c6542537834@nixpkgs.nixlore.dev>
In-Reply-To: <497218@nixpkgs.nixlore.dev>
References: <497218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497218#issuecomment-6542537834
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 497218 --eval local`
Commit: [`4506bc0fe7e9c188f7bbfa7bbb4baf03da096128`](https://github.com/NixOS/nixpkgs/commit/4506bc0fe7e9c188f7bbfa7bbb4baf03da096128) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4506bc0fe7e9c188f7bbfa7bbb4baf03da096128..pull/497218/head))
Merge: [`f476797604ba081687e398ef27a43f9c91f36844`](https://github.com/NixOS/nixpkgs/commit/f476797604ba081687e398ef27a43f9c91f36844)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41191926738/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cp0066b7fswswdj84152vgqb070xfqp8-prometheus-frr-exporter-1.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gsk2wdyssvnlrj5zcamwnb0q7i3g4zqk-prometheus-frr-exporter-1.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/86dfl9yp43h3zy8pbjvf31w5ng8immf8-prometheus-frr-exporter-1.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prometheus-frr-exporter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prometheus-frr-exporter

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- prometheus-frr-exporter
