From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camilladsp: enable darwin build
Date: Fri, 22 May 2026 15:25:02 +0000
Message-ID: <523062.c4520014486@nixpkgs.nixlore.dev>
In-Reply-To: <523062@nixpkgs.nixlore.dev>
References: <523062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523062#issuecomment-4520014486
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523062`
Commit: [`0bf5ad507102b88426d312896f4e903eeb13a6ed`](https://github.com/NixOS/nixpkgs/commit/0bf5ad507102b88426d312896f4e903eeb13a6ed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0bf5ad507102b88426d312896f4e903eeb13a6ed..pull/523062/head))
Merge: [`95204e8e1cd9b1b41bc0dcb495d5017949f16cd9`](https://github.com/NixOS/nixpkgs/commit/95204e8e1cd9b1b41bc0dcb495d5017949f16cd9)

Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/26295948628

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523062-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/5kzm1mw2frwk2f2ha55qkwgc9h4ygsq5-camilladsp-4.1.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523062-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/b2ryqsybh8gq28kz4l4wy181v2ppxw8j-camilladsp-4.1.3
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- camilladsp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- camilladsp
