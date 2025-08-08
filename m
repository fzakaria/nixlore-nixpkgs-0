From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.dotenv, vaultenv: unbreak
Date: Fri, 08 Aug 2025 12:24:47 +0000
Message-ID: <431732.c3167711844@nixpkgs.nixlore.dev>
In-Reply-To: <431732@nixpkgs.nixlore.dev>
References: <431732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431732#issuecomment-3167711844
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 431732`
Commit: `cf670157430334144cd9f029b4730dc5f2a54214`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- haskellPackages.freckle-kafka
- haskellPackages.freckle-kafka.doc

  :white_check_mark: 8 packages built:

- haskellPackages.dotenv
- haskellPackages.dotenv.data
- haskellPackages.dotenv.doc
- haskellPackages.freckle-env
- haskellPackages.freckle-env.doc
- haskellPackages.vaultenv
- haskellPackages.vaultenv.doc
- vaultenv

---

`freckle-kafka` fails somewhere for other dependencies, one of them `selective`, which is fixed in #431990.
