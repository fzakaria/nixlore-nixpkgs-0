From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: enable object determinism by default
Date: Thu, 22 Jan 2026 10:48:30 +0000
Message-ID: <481942.c3783735280@nixpkgs.nixlore.dev>
In-Reply-To: <481942@nixpkgs.nixlore.dev>
References: <481942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481942#issuecomment-3783735280
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481942`
Commit: `77be50b9bdd061e4587c0b8de4b3d8454c77d114`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- haskell.packages.ghc912.haskell-language-server
- oama

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- haskell.packages.ghc912.haskell-language-server
- oama

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- oama
- oama.doc

  :white_check_mark: 1 package built:

- haskell.packages.ghc912.haskell-language-server

---

build failure for oama is in the dependency warp, which I'm pretty sure is just a sandbox-on-darwin thing on the community builder, not something caused by this PR.
