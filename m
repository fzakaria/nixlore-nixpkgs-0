From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plemoljp, plemoljp-{nf,hs}: fix updateScript, 3.0.0 -> 3.1.0
Date: Mon, 10 Aug 2026 06:23:47 +0000
Message-ID: <551014.c5236630347@nixpkgs.nixlore.dev>
In-Reply-To: <551014@nixpkgs.nixlore.dev>
References: <551014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551014#issuecomment-5236630347
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551014`
Commit: `a9de58fc2971f80f1a8508fb9f5c276639fb51f1`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- plemoljp
- plemoljp-hs
- plemoljp-nf
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- plemoljp
- plemoljp-hs
- plemoljp-nf
- tests.config-nix-unit

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tests.config-nix-unit

  :white_check_mark: 3 packages built:

- plemoljp
- plemoljp-hs
- plemoljp-nf

---

tests.config-nix-unit
<pre>          108|           args&#x27;

       … in the right operand of the update (//) operator
         at /nix/store/axmq07zz3v9cnkwrlqw5jyk4cahb4kdd-source/pkgs/stdenv/booter.nix:90:48:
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
