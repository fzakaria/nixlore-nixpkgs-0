From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: 3.8.2 -> 3.8.12
Date: Sat, 14 Nov 2026 04:05:05 +0000
Message-ID: <576868.c6871422245@nixpkgs.nixlore.dev>
In-Reply-To: <576868@nixpkgs.nixlore.dev>
References: <576868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576868#issuecomment-6871422245
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 576868`
Commit: [`1276a50f65601145a19e79dcaca088bcb55f1bb0`](https://github.com/NixOS/nixpkgs/commit/1276a50f65601145a19e79dcaca088bcb55f1bb0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1276a50f65601145a19e79dcaca088bcb55f1bb0..pull/576868/head))
Merge: [`1f1092b47100641dede9b3dba431e8b79551b192`](https://github.com/NixOS/nixpkgs/commit/1f1092b47100641dede9b3dba431e8b79551b192)

Triggered by @mtul0729 (52401682)
Logs: https://github.com/mtul0729/nixpkgs-review-gha/actions/runs/43553720466/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/qwyzzi72fh378svxjy7ybzzd46mm2zbj-siyuan-3.8.10
```
---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- siyuan
