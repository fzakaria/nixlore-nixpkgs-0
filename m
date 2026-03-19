From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miro: env.RUSTFLAGS -> libcosmicAppHook
Date: Thu, 19 Mar 2026 19:45:13 +0000
Message-ID: <501071.c4092858791@nixpkgs.nixlore.dev>
In-Reply-To: <501071@nixpkgs.nixlore.dev>
References: <501071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501071#issuecomment-4092858791
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501071`
Commit: [`33beb863948e8d20196e0eff879cbe7720454757`](https://github.com/NixOS/nixpkgs/commit/33beb863948e8d20196e0eff879cbe7720454757) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/33beb863948e8d20196e0eff879cbe7720454757..pull/501071/head))
Merge: [`65b905ab9d051d9757697bafd1e014d7d3c4d899`](https://github.com/NixOS/nixpkgs/commit/65b905ab9d051d9757697bafd1e014d7d3c4d899)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23312513528

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501071-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y5485rwniwfydzcz1c8z2nnsb9v717y6-miro-0.7.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501071-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7axmg47glamz82z2hiw10jprfixlzlgr-miro-0.7.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- miro

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- miro

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
