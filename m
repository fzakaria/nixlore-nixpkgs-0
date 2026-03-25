From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode-desktop: fix build
Date: Wed, 25 Mar 2026 06:05:55 +0000
Message-ID: <503261.c4124039368@nixpkgs.nixlore.dev>
In-Reply-To: <503261@nixpkgs.nixlore.dev>
References: <503261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503261#issuecomment-4124039368
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503261`
Commit: [`eeb8939277fb5ddf92bf7253b960a32993ed8e4c`](https://github.com/NixOS/nixpkgs/commit/eeb8939277fb5ddf92bf7253b960a32993ed8e4c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eeb8939277fb5ddf92bf7253b960a32993ed8e4c..pull/503261/head))
Merge: [`fe95202522986695f3cd637d061685967cfe4f78`](https://github.com/NixOS/nixpkgs/commit/fe95202522986695f3cd637d061685967cfe4f78)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23526954917

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503261-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/28fcp9xyrr1swrjnh3nkqm2lvxhzkmfd-opencode-desktop-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503261-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f4crbni1yz4cq1fg4nwapc01f8izlgn5-opencode-desktop-1.3.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503261-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q8cqp2qry3m3lxy1g3gn3h6ajg7ad026-opencode-desktop-1.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- opencode-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- opencode-desktop

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- opencode-desktop
