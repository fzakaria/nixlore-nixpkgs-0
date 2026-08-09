From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fava: 1.30.13 -> 1.30.16, simplify frontend compilation
Date: Sun, 09 Aug 2026 22:32:14 +0000
Message-ID: <550920.c5234184793@nixpkgs.nixlore.dev>
In-Reply-To: <550920@nixpkgs.nixlore.dev>
References: <550920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550920#issuecomment-5234184793
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550920`
Commit: `3b823e0368243d28ba82a7254c1fedcd175e57f2`

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- fava
- fava-investor
- python313Packages.fava
- python313Packages.fava-dashboards
- python313Packages.fava-investor
- python313Packages.fava-portfolio-returns
- python314Packages.fava
- python314Packages.fava-dashboards
- python314Packages.fava-investor
- python314Packages.fava-portfolio-returns
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- fava
- fava-investor
- python313Packages.fava
- python313Packages.fava-dashboards
- python313Packages.fava-investor
- python313Packages.fava-portfolio-returns
- python314Packages.fava
- python314Packages.fava-dashboards
- python314Packages.fava-investor
- python314Packages.fava-portfolio-returns
- tests.config-nix-unit

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tests.config-nix-unit

  :white_check_mark: 10 packages built:

- fava
- fava-investor
- python313Packages.fava
- python313Packages.fava-dashboards
- python313Packages.fava-investor
- python313Packages.fava-portfolio-returns
- python314Packages.fava
- python314Packages.fava-dashboards
- python314Packages.fava-investor
- python314Packages.fava-portfolio-returns

---

tests.config-nix-unit
<pre>          108|           args&#x27;

       … in the right operand of the update (//) operator
         at /nix/store/8z0km32yay8jllr7575c1jqz1qrz4496-source/pkgs/stdenv/booter.nix:90:48:
           89|     # for the final stage.
           90|     { allowCustomOverrides = index == 1; } // (stageFun prevStage)
             |                                                ^
           91|   ) (lib.lists.reverseList stageFuns);

       … while evaluating the option `allowUnfree&#x27;:

       … while evaluating definitions from `nixpkgs.config&#x27;:

       (stack trace truncated; use &#x27;--show-trace&#x27; to show the full, detailed trace)

       error: infinite recursion encountered

😢 7/8 successful
error: Tests failed</pre>
