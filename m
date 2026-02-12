From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-wt: 0.14.2 -> 0.17.0
Date: Thu, 12 Feb 2026 00:10:15 +0000
Message-ID: <486496.c3887915562@nixpkgs.nixlore.dev>
In-Reply-To: <486496@nixpkgs.nixlore.dev>
References: <486496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486496#issuecomment-3887915562
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 486496`
Commit: [`581510de6764f402ab65fc69915af8ac4b6de8d0`](https://github.com/NixOS/nixpkgs/commit/581510de6764f402ab65fc69915af8ac4b6de8d0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/581510de6764f402ab65fc69915af8ac4b6de8d0..pull/486496/head))
Merge: [`77a2716f4065d1ef0428d153a4beb4486a586f11`](https://github.com/NixOS/nixpkgs/commit/77a2716f4065d1ef0428d153a4beb4486a586f11)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21927949313

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-486496-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ij168bv4yihhx8mf8n2k9dc2q7b56hx1-git-wt-0.17.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-486496-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dfvy5xxp81s9hff5lwd3793sl6jqy39r-git-wt-0.17.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-486496-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bx1iyhgvvpl2kya18ckwnw0z1hhh48ci-git-wt-0.17.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-486496-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/krgbx37f4zcgsk9af3ajyvjy32im24l3-git-wt-0.17.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- git-wt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- git-wt

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- git-wt

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- git-wt
