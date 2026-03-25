From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ezquake: fix build
Date: Wed, 25 Mar 2026 01:23:10 +0000
Message-ID: <503208.c4122504984@nixpkgs.nixlore.dev>
In-Reply-To: <503208@nixpkgs.nixlore.dev>
References: <503208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503208#issuecomment-4122504984
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503208`
Commit: [`48a6c4105f0dd605926574470b2af6be7c9e35d8`](https://github.com/NixOS/nixpkgs/commit/48a6c4105f0dd605926574470b2af6be7c9e35d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/48a6c4105f0dd605926574470b2af6be7c9e35d8..pull/503208/head))
Merge: [`d2403e4e5059e89edbf4f10b5ffb525f17bd8800`](https://github.com/NixOS/nixpkgs/commit/d2403e4e5059e89edbf4f10b5ffb525f17bd8800)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23520230840

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503208-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3y15i0fmf7b6a7d0krc85wnyb2sk64rh-ezquake-3.6.9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503208-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nq3cmn0jjjj9id0w6glbsjhcyg7p3bll-ezquake-3.6.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ezquake

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ezquake
