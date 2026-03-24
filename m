From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.certbot-nginx: fix build
Date: Tue, 24 Mar 2026 19:02:36 +0000
Message-ID: <502902.c4120687802@nixpkgs.nixlore.dev>
In-Reply-To: <502902@nixpkgs.nixlore.dev>
References: <502902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502902#issuecomment-4120687802
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

certbot-full fails transitively due to [broken xmlsec](https://hydra.nixos.org/build/324620650).

## `nixpkgs-review` result for [#502902](https://github.com/NixOS/nixpkgs/pull/502902)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502902`
Commit: [`98dd86496b5b74bc03e4d1bf900434cd33331578`](https://github.com/NixOS/nixpkgs/commit/98dd86496b5b74bc03e4d1bf900434cd33331578) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/98dd86496b5b74bc03e4d1bf900434cd33331578..pull/502902/head))
Merge: [`17be457eb5664c7236ba6f92497bc91cfb4d2a25`](https://github.com/NixOS/nixpkgs/commit/17be457eb5664c7236ba6f92497bc91cfb4d2a25)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/23506887152

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- certbot-full
- python313Packages.certbot-nginx
- python313Packages.certbot-nginx.dist
- python314Packages.certbot-nginx
- python314Packages.certbot-nginx.dist

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- certbot-full
- python313Packages.certbot-nginx
- python313Packages.certbot-nginx.dist
- python314Packages.certbot-nginx
- python314Packages.certbot-nginx.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- certbot-full

  :white_check_mark: 4 packages built:

- python313Packages.certbot-nginx
- python313Packages.certbot-nginx.dist
- python314Packages.certbot-nginx
- python314Packages.certbot-nginx.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- certbot-full
- python313Packages.certbot-nginx
- python313Packages.certbot-nginx.dist
- python314Packages.certbot-nginx
- python314Packages.certbot-nginx.dist
