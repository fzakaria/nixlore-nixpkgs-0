From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: fix building with musl
Date: Fri, 10 Jul 2026 11:42:01 +0000
Message-ID: <540039.c4934917980@nixpkgs.nixlore.dev>
In-Reply-To: <540039@nixpkgs.nixlore.dev>
References: <540039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540039#issuecomment-4934917980
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 540039 --pkgs=pkgsMusl --package=folly`
Commit: [`319fb99e3283a92440a7c717599b7653b9abc133`](https://github.com/NixOS/nixpkgs/commit/319fb99e3283a92440a7c717599b7653b9abc133) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/319fb99e3283a92440a7c717599b7653b9abc133..pull/540039/head))
Merge: [`7cac7f2b4416cfb638ff0267c5b246895ebb0096`](https://github.com/NixOS/nixpkgs/commit/7cac7f2b4416cfb638ff0267c5b246895ebb0096)

Logs: https://github.com/hmenke/nixpkgs-review-gha/actions/runs/29081325441/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/jf04bllpi6h55i22mz0pp9kq585a9ds8-folly-2026.01.19.00 \
  /nix/store/di93y1zyxyp5866fzqpjj95zlc70aq4f-folly-2026.01.19.00-dev
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pkgsMusl.folly

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
