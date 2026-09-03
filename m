From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treemd: 0.6.0 -> 0.7.0
Date: Thu, 03 Sep 2026 22:07:16 +0000
Message-ID: <559663.c5532765400@nixpkgs.nixlore.dev>
In-Reply-To: <559663@nixpkgs.nixlore.dev>
References: <559663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559663#issuecomment-5532765400
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`00a1ae2`](https://github.com/Defelo/nixpkgs-review-gha/commit/00a1ae218166f61cbae1a21295bc11f602d8c7c3))

Command: `nixpkgs-review pr 559663`
Commit: [`00ec4c2c50b80a9a0525852c2b12379aeceb7d7f`](https://github.com/NixOS/nixpkgs/commit/00ec4c2c50b80a9a0525852c2b12379aeceb7d7f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/00ec4c2c50b80a9a0525852c2b12379aeceb7d7f..pull/559663/head))
Merge: [`12914f8acba1bfbcca55b2d2eefe15abb4603249`](https://github.com/NixOS/nixpkgs/commit/12914f8acba1bfbcca55b2d2eefe15abb4603249)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/33810500467/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/anvlmcw0yxn8ya71yay18s9p6j19vjxy-treemd-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rnkhgp77z7x0q5nnaayyyfv5pgs6f74s-treemd-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0zjxfncj2xlvj5a4lrwy132zybcsr5yw-treemd-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- treemd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- treemd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- treemd
