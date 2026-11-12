From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpit: 370 -> 372
Date: Thu, 12 Nov 2026 15:22:43 +0000
Message-ID: <586865.c6827724345@nixpkgs.nixlore.dev>
In-Reply-To: <586865@nixpkgs.nixlore.dev>
References: <586865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586865#issuecomment-6827724345
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586865`
Commit: [`7e9bc6fa66112bb53452e4645f551ed25044d5f7`](https://github.com/NixOS/nixpkgs/commit/7e9bc6fa66112bb53452e4645f551ed25044d5f7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7e9bc6fa66112bb53452e4645f551ed25044d5f7..pull/586865/head))
Merge: [`10b7977adbc7e599cc1d296f005addc0e410f81d`](https://github.com/NixOS/nixpkgs/commit/10b7977adbc7e599cc1d296f005addc0e410f81d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43246224679/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ijv2jgpqq68ipzpx5kn3qvmca6qxbsp5-cockpit-podman-133 \
  /nix/store/ndpnzbvdh233pqab8s8dbxah6r0k9wbc-cockpit-machines-359 \
  /nix/store/45ynw3aj37l6qfnwni8r8hpmrjyn5zxj-cockpit-files-47 \
  /nix/store/1a7c95df4jhp2m7flahpnas040g9asbs-cockpit-372
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3h60z4gnhdvmcxqcgc2mxcyd3zp7d8x1-cockpit-podman-133 \
  /nix/store/r5qqr076irg72in3d07ybpgv76b2f33r-cockpit-372 \
  /nix/store/5qmch7nvjf3740ph2dym500hyamcfiiq-cockpit-machines-359 \
  /nix/store/d1k4iw5w5iyllb515brkaavnlargdnmz-cockpit-files-47
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- cockpit-files
- cockpit-podman
- cockpit-machines
- cockpit

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- cockpit-machines
- cockpit-podman
- cockpit-files
- cockpit
