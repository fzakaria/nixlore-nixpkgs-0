From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ingredient-parser-nlp: 2.4.0 -> 2.5.0
Date: Sun, 08 Feb 2026 02:00:37 +0000
Message-ID: <487174.c3865932757@nixpkgs.nixlore.dev>
In-Reply-To: <487174@nixpkgs.nixlore.dev>
References: <487174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487174#issuecomment-3865932757
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fine: mealie (a dependent) fails to build because rapidfuzz (a non-dependent) does.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 487174`
Commit: `9aee687d4b95d56ac47ee2511c9646b2e88c5c04`

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- mealie
- mealie.dist

  :white_check_mark: 4 packages built:

- python313Packages.ingredient-parser-nlp
- python313Packages.ingredient-parser-nlp.dist
- python314Packages.ingredient-parser-nlp
- python314Packages.ingredient-parser-nlp.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- mealie
- mealie.dist

  :white_check_mark: 4 packages built:

- python313Packages.ingredient-parser-nlp
- python313Packages.ingredient-parser-nlp.dist
- python314Packages.ingredient-parser-nlp
- python314Packages.ingredient-parser-nlp.dist
