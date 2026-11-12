From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talosctl: 1.14.5 -> 1.14.6
Date: Thu, 12 Nov 2026 19:48:54 +0000
Message-ID: <586986.c6834222411@nixpkgs.nixlore.dev>
In-Reply-To: <586986@nixpkgs.nixlore.dev>
References: <586986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586986#issuecomment-6834222411
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586986`
Commit: [`c01f698872d1a7612015a1f72a0e1c69d17bb2de`](https://github.com/NixOS/nixpkgs/commit/c01f698872d1a7612015a1f72a0e1c69d17bb2de) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c01f698872d1a7612015a1f72a0e1c69d17bb2de..pull/586986/head))
Merge: [`79ae3951c9f81022a69e1ad0860a7368f6682c56`](https://github.com/NixOS/nixpkgs/commit/79ae3951c9f81022a69e1ad0860a7368f6682c56)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43268911926/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2787jp6jn17xj3npdykg5nyjr4hq6dbf-talosctl-1.14.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iyhz1lkpvn7smfchjs4gz8ragfxq4br3-talosctl-1.14.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k8cjycpnsnfnyqxlc7idslava7m7niyw-talosctl-1.14.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- talosctl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- talosctl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- talosctl
