From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: 3.8.2 -> 3.8.12
Date: Wed, 21 Oct 2026 15:39:20 +0000
Message-ID: <576868.c6319968638@nixpkgs.nixlore.dev>
In-Reply-To: <576868@nixpkgs.nixlore.dev>
References: <576868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576868#issuecomment-6319968638
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 576868`
Commit: [`ba924c31d3fa41cfe5c44484e5cb439f7801148d`](https://github.com/NixOS/nixpkgs/commit/ba924c31d3fa41cfe5c44484e5cb439f7801148d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ba924c31d3fa41cfe5c44484e5cb439f7801148d..pull/576868/head))
Merge: [`8b9a30e6ed93c9afbb1ec0948e94e3e33114a1ad`](https://github.com/NixOS/nixpkgs/commit/8b9a30e6ed93c9afbb1ec0948e94e3e33114a1ad)

Logs: https://github.com/mtul0729/nixpkgs-review-gha/actions/runs/39624131406/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/35605bxhy8cp42ma8yxylbs7s4b4q7nb-siyuan-3.8.8
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- siyuan

---
### `aarch64-linux`

  :x: 1 package failed to build:

- siyuan

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- siyuan
