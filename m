From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] srelay: 0.4.8 -> 0.4.9, add enovamaker as maintainer
Date: Mon, 19 Oct 2026 16:01:19 +0000
Message-ID: <575793.c6271513665@nixpkgs.nixlore.dev>
In-Reply-To: <575793@nixpkgs.nixlore.dev>
References: <575793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575793#issuecomment-6271513665
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575793`
Commit: [`ea0aee4cb8cd0e7791fee427e8088595922eddbe`](https://github.com/NixOS/nixpkgs/commit/ea0aee4cb8cd0e7791fee427e8088595922eddbe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea0aee4cb8cd0e7791fee427e8088595922eddbe..pull/575793/head))
Merge: [`49dbcc33bd9f4bf2c46a783fde489d62d800f2cc`](https://github.com/NixOS/nixpkgs/commit/49dbcc33bd9f4bf2c46a783fde489d62d800f2cc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39279853115/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q2vic91r6wg00ylqk0dwmlz1xmfyxrbk-srelay-0.4.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bnnaqvns21yvrky176wwakdd61ss47gd-srelay-0.4.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- srelay

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- srelay
