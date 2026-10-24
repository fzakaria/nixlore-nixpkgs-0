From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suwayomi-server: 2.1.1867 -> 2.3.2243
Date: Sat, 24 Oct 2026 22:15:42 +0000
Message-ID: <539813.c6390210416@nixpkgs.nixlore.dev>
In-Reply-To: <539813@nixpkgs.nixlore.dev>
References: <539813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539813#issuecomment-6390210416
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 539813 --eval local`
Commit: [`87c49321772f27fd8a9a114d4ccca04bfeba4345`](https://github.com/NixOS/nixpkgs/commit/87c49321772f27fd8a9a114d4ccca04bfeba4345) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/87c49321772f27fd8a9a114d4ccca04bfeba4345..pull/539813/head))
Merge: [`d2421115958f78cb2bd65fa1628fbd395b098c1e`](https://github.com/NixOS/nixpkgs/commit/d2421115958f78cb2bd65fa1628fbd395b098c1e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40135533772/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4yiwma220yk345jkwlxw896q0b14vaih-suwayomi-server-2.3.2243
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hxjm0909nq9j9cpp3rxyr0jzkhqsc143-suwayomi-server-2.3.2243
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5bbh12l9k9zwyjl7w3105ad8bwbnlmjf-suwayomi-server-2.3.2243
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- suwayomi-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- suwayomi-server

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- suwayomi-server
