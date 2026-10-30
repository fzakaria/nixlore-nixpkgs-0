From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffyml: 1.8.2 -> 1.8.3
Date: Fri, 30 Oct 2026 05:10:00 +0000
Message-ID: <580789.c6515495268@nixpkgs.nixlore.dev>
In-Reply-To: <580789@nixpkgs.nixlore.dev>
References: <580789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580789#issuecomment-6515495268
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580789`
Commit: [`4c1b90e19b8a59ced56ad224348c22d88b3b164b`](https://github.com/NixOS/nixpkgs/commit/4c1b90e19b8a59ced56ad224348c22d88b3b164b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4c1b90e19b8a59ced56ad224348c22d88b3b164b..pull/580789/head))
Merge: [`e1341fe246d675ae02f1281e975254cde551c044`](https://github.com/NixOS/nixpkgs/commit/e1341fe246d675ae02f1281e975254cde551c044)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41006465669/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kzgc1mppy1052rw9y3s0bzpmx3f3pavh-diffyml-1.8.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3bwiv2lkllk2s4hqcxhyf4nws4zcx4bk-diffyml-1.8.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zkjfhz3i1k585897fs5fncxggrlmk69w-diffyml-1.8.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- diffyml

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- diffyml

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- diffyml
