From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 0.15.2 -> 0.15.4
Date: Thu, 16 Oct 2025 16:02:28 +0000
Message-ID: <452506.c3411591282@nixpkgs.nixlore.dev>
In-Reply-To: <452506@nixpkgs.nixlore.dev>
References: <452506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452506#issuecomment-3411591282
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452506`
Commit: [`a5a599e60cf400cb6b2e0e1f68eba0437d074c90`](https://github.com/NixOS/nixpkgs/commit/a5a599e60cf400cb6b2e0e1f68eba0437d074c90) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a5a599e60cf400cb6b2e0e1f68eba0437d074c90..pull/452506/head))
Merge: [`d494084be6fe1f820997dbe142acd105d2b4fba9`](https://github.com/NixOS/nixpkgs/commit/d494084be6fe1f820997dbe142acd105d2b4fba9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18566743579

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452506-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mw2l0casyzvh90f35n1zg3k66yxa0702-opencode-0.15.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452506-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zs8qwhqp8kd1pf9xljgd14gvx3iz0knk-opencode-0.15.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-452506-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hggaai1s1hblm0a7gx8s8fhpxh22cicr-opencode-0.15.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-452506-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d4s1nimp8v3didyl2inwvh8751183sxv-opencode-0.15.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- opencode

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- opencode

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- opencode

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- opencode
