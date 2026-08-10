From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastmcp: 3.3.1 -> 3.4.7
Date: Mon, 10 Aug 2026 06:39:11 +0000
Message-ID: <550844.c5236754937@nixpkgs.nixlore.dev>
In-Reply-To: <550844@nixpkgs.nixlore.dev>
References: <550844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550844#issuecomment-5236754937
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550844`
Commit: `6af365fb70b73d0afc67397ab5b5689a76a943ec`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tests.config-nix-unit

  :white_check_mark: 10 packages built:

- ha-mcp
- mcp-nixos
- oterm
- pdf-mcp
- python313Packages.fastmcp
- python313Packages.fastmcp-slim
- python313Packages.pylitterbot
- python314Packages.fastmcp
- python314Packages.fastmcp-slim
- python314Packages.pylitterbot

---

tests.config-nix-unit
<pre>          108|           args&#x27;

       … in the right operand of the update (//) operator
         at /nix/store/lxr7mwzf3wysjg2wz8hqk3yl534ih9r3-source/pkgs/stdenv/booter.nix:90:48:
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
