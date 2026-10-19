From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-zfs-exporter: 2.4.2 -> 2.5.2
Date: Mon, 19 Oct 2026 22:46:38 +0000
Message-ID: <575499.c6279030277@nixpkgs.nixlore.dev>
In-Reply-To: <575499@nixpkgs.nixlore.dev>
References: <575499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575499#issuecomment-6279030277
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575499`
Commit: [`93b9a7bde1bc047dbe212c92bd645f3e2771db5d`](https://github.com/NixOS/nixpkgs/commit/93b9a7bde1bc047dbe212c92bd645f3e2771db5d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/93b9a7bde1bc047dbe212c92bd645f3e2771db5d..pull/575499/head))
Merge: [`c15ef5100be96c6514b75e27bbda3431f19a5608`](https://github.com/NixOS/nixpkgs/commit/c15ef5100be96c6514b75e27bbda3431f19a5608)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39335115191/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a9ryw1ni12sdw0h6hl1nf1zmvq5s9d3k-zfs_exporter-2.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hfwkkrsqns8572hvax5clp3y49jg0qx8-zfs_exporter-2.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iyfzil97hhsndfpazjalxbiv2738pl3z-zfs_exporter-2.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prometheus-zfs-exporter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prometheus-zfs-exporter

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- prometheus-zfs-exporter
