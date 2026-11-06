From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcl8Packages.tclcurl: 7.22.1 -> 7.23.0
Date: Fri, 06 Nov 2026 01:30:40 +0000
Message-ID: <583753.c6674272933@nixpkgs.nixlore.dev>
In-Reply-To: <583753@nixpkgs.nixlore.dev>
References: <583753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583753#issuecomment-6674272933
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583753`
Commit: [`6b1f27fc8aba30e1f1c79777b626baf66e88e3ec`](https://github.com/NixOS/nixpkgs/commit/6b1f27fc8aba30e1f1c79777b626baf66e88e3ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6b1f27fc8aba30e1f1c79777b626baf66e88e3ec..pull/583753/head))
Merge: [`dc8301e84c8b7ae72f3b20a65d8211b8cf5e35aa`](https://github.com/NixOS/nixpkgs/commit/dc8301e84c8b7ae72f3b20a65d8211b8cf5e35aa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42142773314/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zch1zg93hg632f19hzjsyw4mgp48slzp-tclcurl-7.23.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yc7qssknlfy0qhb6aix13m1y2s1alh2r-tclcurl-7.23.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jkr8gja1yf9frdc9db0rp166ialw7y2w-tclcurl-7.23.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tcl8Packages.tclcurl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tcl8Packages.tclcurl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tcl8Packages.tclcurl
