From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.exercism-cli-fish-wrapper: 0-unstable-2026-09-29 -> 0-unstable-2026-11-26
Date: Thu, 22 Oct 2026 19:35:36 +0000
Message-ID: <572593.c6349571541@nixpkgs.nixlore.dev>
In-Reply-To: <572593@nixpkgs.nixlore.dev>
References: <572593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572593#issuecomment-6349571541
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 572593`
Commit: [`236c8fb7bc1f92a93638518f1d04fc59ba033b10`](https://github.com/NixOS/nixpkgs/commit/236c8fb7bc1f92a93638518f1d04fc59ba033b10) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/236c8fb7bc1f92a93638518f1d04fc59ba033b10..pull/572593/head))
Merge: [`e79681cfe84766803f1ef5c4942bdb18ee2d9a96`](https://github.com/NixOS/nixpkgs/commit/e79681cfe84766803f1ef5c4942bdb18ee2d9a96)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39839971557/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/psizmd5iyasj4d4khvrmp1djl27a6m04-fishplugin-exercism-cli-fish-wrapper-0-unstable-2026-10-13
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8gas0ivkaiicrlm92ywafk6w45sl6d9j-fishplugin-exercism-cli-fish-wrapper-0-unstable-2026-10-13
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nyfw10qzv1a4m2vjs9imycq4c4qxrxld-fishplugin-exercism-cli-fish-wrapper-0-unstable-2026-10-13
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fishPlugins.exercism-cli-fish-wrapper

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fishPlugins.exercism-cli-fish-wrapper

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fishPlugins.exercism-cli-fish-wrapper
