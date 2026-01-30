From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadcn: 2.0.3 -> 3.7.0
Date: Fri, 30 Jan 2026 16:45:58 +0000
Message-ID: <485385.c3824675335@nixpkgs.nixlore.dev>
In-Reply-To: <485385@nixpkgs.nixlore.dev>
References: <485385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485385#issuecomment-3824675335
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#485385](https://github.com/NixOS/nixpkgs/pull/485385)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485385`
Commit: [`ca7fd26b0d7219f4f2b49769ec02bb8f0ed46d59`](https://github.com/NixOS/nixpkgs/commit/ca7fd26b0d7219f4f2b49769ec02bb8f0ed46d59) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ca7fd26b0d7219f4f2b49769ec02bb8f0ed46d59..pull/485385/head))
Merge: [`5175c955c95825a9c4f316e7bb291fc3dca96a77`](https://github.com/NixOS/nixpkgs/commit/5175c955c95825a9c4f316e7bb291fc3dca96a77)

Logs: https://github.com/mana-byte/nixpkgs-review-gha/actions/runs/21522215213

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- shadcn

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- shadcn

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- shadcn

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- shadcn

Error: hash mismatch for darwin
```

error: hash mismatch in fixed-output derivation '/nix/store/ikf3y5ayhcw6vixafwhqqz2fxs6nycjc-shadcn-pnpm-deps.drv':
         specified: sha256-7tAwEeh7zhTkGS7hzR3iK4IGWKoibocuCFWHKdx4s2o=
            got:    sha256-rR4XNapFNoBJsov0s7FufIFPKBWpvyQMcEJSjpTDoSM=
error: Cannot build '/nix/store/ir2xk3g8091ayydadi1vvnpdfl3lmph1-shadcn-3.7.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2jbbq9pvfsf1dr8033jypvaf4qcykvjc-shadcn-3.7.0
error: Build failed due to failed dependency
error: Cannot build '/nix/store/ww2z50j2zyr9yw4zbddhz926ipdv3brd-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/x3p4ak7a33srrxjp9qdlfwvk6s80ab9c-review-shell
error: Build failed due to failed dependency
1 package failed to build:
shadcn

```
