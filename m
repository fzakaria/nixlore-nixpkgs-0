From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-pve-exporter: 3.8.3 -> 3.12.0
Date: Sun, 25 Oct 2026 14:06:29 +0000
Message-ID: <524058.c6398643996@nixpkgs.nixlore.dev>
In-Reply-To: <524058@nixpkgs.nixlore.dev>
References: <524058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524058#issuecomment-6398643996
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 524058`
Commit: [`229121cc42cfbb7e81dd6eb1136cf08ab960cbe3`](https://github.com/NixOS/nixpkgs/commit/229121cc42cfbb7e81dd6eb1136cf08ab960cbe3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/229121cc42cfbb7e81dd6eb1136cf08ab960cbe3..pull/524058/head))
Merge: [`d7b661e8001329e414608342132a2e92d70aa3c5`](https://github.com/NixOS/nixpkgs/commit/d7b661e8001329e414608342132a2e92d70aa3c5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40200016058/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wvh5znnms0zan72y42hvhsg29z73r3fm-prometheus_pve_exporter-3.10.1-dist \
  /nix/store/wj7gzg9yl9l1kbv907f1a6k4vlsb1kgf-prometheus_pve_exporter-3.10.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zzwk57c273prv75cpv7rzx34495bb5a9-prometheus_pve_exporter-3.10.1-dist \
  /nix/store/22cdslg2xfqf66a2nif7y6p444qsmr7p-prometheus_pve_exporter-3.10.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/273bmwkaxf2h9n6mfhg9a158gjmm2h6r-prometheus_pve_exporter-3.10.1 \
  /nix/store/2nmy4waxw90fvkrmbdh6vvm8wwlb7k61-prometheus_pve_exporter-3.10.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prometheus-pve-exporter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prometheus-pve-exporter

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- prometheus-pve-exporter
