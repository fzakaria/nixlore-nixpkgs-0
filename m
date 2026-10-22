From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parca: 0.28.0 -> 0.29.1
Date: Thu, 22 Oct 2026 06:50:04 +0000
Message-ID: <569003.c6334646475@nixpkgs.nixlore.dev>
In-Reply-To: <569003@nixpkgs.nixlore.dev>
References: <569003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569003#issuecomment-6334646475
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569003`
Commit: [`4757fc2d0db8556c3a97a75312bf1557db422607`](https://github.com/NixOS/nixpkgs/commit/4757fc2d0db8556c3a97a75312bf1557db422607) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4757fc2d0db8556c3a97a75312bf1557db422607..pull/569003/head))
Merge: [`5a213dc141511a8d228f98d7177f364307fa1f22`](https://github.com/NixOS/nixpkgs/commit/5a213dc141511a8d228f98d7177f364307fa1f22)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39628786267/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9bg6qqcd86brv3w20kcpxa4xjkinwjxj-parca-0.29.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b3430q636nkazwqpsw2dkhfhs69gbigx-parca-0.29.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- parca

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- parca

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
