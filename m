From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaugePlugins.screenshot: 0.3.2 -> 1.0.4
Date: Sat, 14 Nov 2026 09:08:40 +0000
Message-ID: <587584.c6874987270@nixpkgs.nixlore.dev>
In-Reply-To: <587584@nixpkgs.nixlore.dev>
References: <587584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587584#issuecomment-6874987270
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587584`
Commit: [`f8abd18614eada016468c8c494d7abf3f38e740d`](https://github.com/NixOS/nixpkgs/commit/f8abd18614eada016468c8c494d7abf3f38e740d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f8abd18614eada016468c8c494d7abf3f38e740d..pull/587584/head))
Merge: [`e163d8bd05263435dce0e6261216b7f8ab3db027`](https://github.com/NixOS/nixpkgs/commit/e163d8bd05263435dce0e6261216b7f8ab3db027)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43578642364/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dx5ba8izambm9qm98lpiwfv058hjgj1n-gauge-plugin-screenshot-1.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/igqc58srr6qaqblac2l3apvf9kln9hdj-gauge-plugin-screenshot-1.0.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rgnjfbd5z0p8d3106fvh4nw24r1bcm85-gauge-plugin-screenshot-1.0.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gaugePlugins.screenshot

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gaugePlugins.screenshot

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gaugePlugins.screenshot
