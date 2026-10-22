From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.skim: 0.30.0 -> 0.31.0
Date: Thu, 22 Oct 2026 10:52:01 +0000
Message-ID: <568410.c6338967793@nixpkgs.nixlore.dev>
In-Reply-To: <568410@nixpkgs.nixlore.dev>
References: <568410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568410#issuecomment-6338967793
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568410`
Commit: [`d890296d4fa44812908681b938a1f1a6b8cc11b3`](https://github.com/NixOS/nixpkgs/commit/d890296d4fa44812908681b938a1f1a6b8cc11b3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d890296d4fa44812908681b938a1f1a6b8cc11b3..pull/568410/head))
Merge: [`2a827279c17bc3d46c5d46ff882655e23540c3fc`](https://github.com/NixOS/nixpkgs/commit/2a827279c17bc3d46c5d46ff882655e23540c3fc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39653807508/attempts/3

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0snzbyqz9j1kj3ha59dw5bfhn5mq0l5p-nu_plugin_skim-0.31.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n597438d8q00inr3gqpfkvrlic1b1jfc-nu_plugin_skim-0.31.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l1k03svg9idmi5ifnlpppj9zwn1jk751-nu_plugin_skim-0.31.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nushellPlugins.skim

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nushellPlugins.skim

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nushellPlugins.skim
