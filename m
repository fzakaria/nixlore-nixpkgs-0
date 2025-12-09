From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] flarum: run composer update
Date: Tue, 09 Dec 2025 22:33:48 +0000
Message-ID: <469219.c3634568555@nixpkgs.nixlore.dev>
In-Reply-To: <469219@nixpkgs.nixlore.dev>
References: <469219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469219#issuecomment-3634568555
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 469219`
Commit: [`e7a692c78f8ec8d5a6ceb1dff4dab272c66dd225`](https://github.com/NixOS/nixpkgs/commit/e7a692c78f8ec8d5a6ceb1dff4dab272c66dd225) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e7a692c78f8ec8d5a6ceb1dff4dab272c66dd225..pull/469219/head))
Merge: [`2eee84be03816923461dcc78b11e50608d8f6c95`](https://github.com/NixOS/nixpkgs/commit/2eee84be03816923461dcc78b11e50608d8f6c95)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20080521079

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469219-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/h82430n6r03rr8waf4m7lfzlqk7wfmhv-flarum-1.8.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469219-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4g6waa6p112cbni2lmhhqi6i0clgcl4l-flarum-1.8.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469219-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vmwzhlqyzvna7slij51hxclzvlrrxagf-flarum-1.8.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469219-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1sivf5mx20kd2nnskxvw00irwwyrkcf1-flarum-1.8.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- flarum

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- flarum

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- flarum

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- flarum
