From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exegol: 5.1.2 -> 5.1.8
Date: Fri, 02 Jan 2026 23:24:03 +0000
Message-ID: <476408.c3706465795@nixpkgs.nixlore.dev>
In-Reply-To: <476408@nixpkgs.nixlore.dev>
References: <476408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476408#issuecomment-3706465795
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476408`
Commit: [`56518a9f8bcb7edb34849cd25391ec5c51eeaeea`](https://github.com/NixOS/nixpkgs/commit/56518a9f8bcb7edb34849cd25391ec5c51eeaeea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/56518a9f8bcb7edb34849cd25391ec5c51eeaeea..pull/476408/head))
Merge: [`63eabfec0f3a0a16a75fb10391b5da76589f0727`](https://github.com/NixOS/nixpkgs/commit/63eabfec0f3a0a16a75fb10391b5da76589f0727)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/20668482250

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476408-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sz6grwd4dmckds6nhsv55zjvr2xp2w9w-exegol-5.1.8 \
  /nix/store/2njlr5f2gr798lgg1y3vnyla0zzwmjf0-exegol-5.1.8-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476408-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ma5nv139hhc0n3617mlpscp9m92jzpmm-exegol-5.1.8 \
  /nix/store/ac27v0163fgyjxk2j5vc61g1lfymnklx-exegol-5.1.8-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476408-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/75r0hvs2vj5lyl1q87n7rnr7fyizimhx-exegol-5.1.8 \
  /nix/store/jkrb2wa0x21kja4qfl4d4px3vaanz3va-exegol-5.1.8-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476408-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jdhagcignm2yqb1057isfmxla3lakwsk-exegol-5.1.8 \
  /nix/store/g5zjyymzk8a4nxmxjpncnis6j7srs2ac-exegol-5.1.8-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- exegol
- exegol.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- exegol
- exegol.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- exegol
- exegol.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- exegol
- exegol.dist
