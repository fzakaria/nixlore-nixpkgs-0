From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.jupynvim: init at 0.4.4
Date: Sun, 09 Aug 2026 16:55:13 +0000
Message-ID: <550829.c5232656152@nixpkgs.nixlore.dev>
In-Reply-To: <550829@nixpkgs.nixlore.dev>
References: <550829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550829#issuecomment-5232656152
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550829`
Commit: `c4999317c24a2bff7e6f3a77c2de7427234078e7`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- tests.config-nix-unit
- vimPlugins.jupynvim

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- tests.config-nix-unit
- vimPlugins.jupynvim

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tests.config-nix-unit

  :white_check_mark: 1 package built:

- vimPlugins.jupynvim

---

tests.config-nix-unit
<pre>          108|           args&#x27;

       … in the right operand of the update (//) operator
         at /nix/store/qs76w0an2wmbj3yrkq61aw8p6blm6752-source/pkgs/stdenv/booter.nix:90:48:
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
