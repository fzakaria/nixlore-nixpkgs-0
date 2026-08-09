From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eilmeldung: init at 1.7.2
Date: Sun, 09 Aug 2026 17:06:43 +0000
Message-ID: <550571.c5232703211@nixpkgs.nixlore.dev>
In-Reply-To: <550571@nixpkgs.nixlore.dev>
References: <550571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550571#issuecomment-5232703211
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
2026-08-09T16:02:48.9764560Z config-nix-unit> ☢️ testStandaloneConfigFunctionPkgs
2026-08-09T16:02:48.9765440Z config-nix-unit> error:
2026-08-09T16:02:48.9765940Z config-nix-unit>        … while evaluating a branch condition
2026-08-09T16:02:48.9766650Z config-nix-unit>          at /nix/store/y44zhpzz9bmirqb2mp9v1gk61jy8a8nl-source/pkgs/stdenv/booter.nix:107:9:
2026-08-09T16:02:48.9767990Z config-nix-unit>           106|       thisStage =
2026-08-09T16:02:48.9768520Z config-nix-unit>           107|         if args.__raw or false then
2026-08-09T16:02:48.9768890Z config-nix-unit>              |         ^
2026-08-09T16:02:48.9769300Z config-nix-unit>           108|           args'
2026-08-09T16:02:48.9769980Z config-nix-unit> 
2026-08-09T16:02:48.9770610Z config-nix-unit>        … in the right operand of the update (//) operator
2026-08-09T16:02:48.9773520Z config-nix-unit>          at /nix/store/y44zhpzz9bmirqb2mp9v1gk61jy8a8nl-source/pkgs/stdenv/booter.nix:90:48:
2026-08-09T16:02:48.9774080Z config-nix-unit>            89|     # for the final stage.
2026-08-09T16:02:48.9774540Z config-nix-unit>            90|     { allowCustomOverrides = index == 1; } // (stageFun prevStage)
2026-08-09T16:02:48.9775100Z config-nix-unit>              |                                                ^
2026-08-09T16:02:48.9775590Z config-nix-unit>            91|   ) (lib.lists.reverseList stageFuns);
2026-08-09T16:02:48.9776070Z config-nix-unit> 
2026-08-09T16:02:48.9776430Z config-nix-unit>        … while evaluating the option `allowUnfree':
2026-08-09T16:02:48.9776790Z config-nix-unit> 
2026-08-09T16:02:48.9777160Z config-nix-unit>        … while evaluating definitions from `nixpkgs.config':
2026-08-09T16:02:48.9778800Z config-nix-unit> 
2026-08-09T16:02:48.9779260Z config-nix-unit>        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
2026-08-09T16:02:48.9779710Z config-nix-unit> 
2026-08-09T16:02:48.9780010Z config-nix-unit>        error: infinite recursion encountered
2026-08-09T16:02:48.9780340Z config-nix-unit> 
2026-08-09T16:02:48.9780660Z config-nix-unit> 
2026-08-09T16:02:48.9781060Z config-nix-unit> 😢 7/8 successful
2026-08-09T16:02:48.9871280Z config-nix-unit> error: Tests failed
2026-08-09T16:02:49.0177190Z error: Cannot build '/nix/store/yxhajkkwamk21xpm5vdkwd5x19nv0kzn-config-nix-unit.drv'.
2026-08-09T16:02:49.0177740Z        Reason: builder failed with exit code 1.
2026-08-09T16:02:49.0178140Z        Output paths:
2026-08-09T16:02:49.0178590Z          /nix/store/435xbrf6m1b2y82a6ixc8zc127l06jpm-config-nix-unit
2026-08-09T16:02:49.0178950Z        Last 25 log lines:
2026-08-09T16:02:49.0179380Z        >        … while evaluating a branch condition
2026-08-09T16:02:49.0179870Z        >          at /nix/store/y44zhpzz9bmirqb2mp9v1gk61jy8a8nl-source/pkgs/stdenv/booter.nix:107:9:
2026-08-09T16:02:49.0180310Z        >           106|       thisStage =
2026-08-09T16:02:49.0180640Z        >           107|         if args.__raw or false then
2026-08-09T16:02:49.0180940Z        >              |         ^
2026-08-09T16:02:49.0181200Z        >           108|           args'
2026-08-09T16:02:49.0181460Z        >
2026-08-09T16:02:49.0181760Z        >        … in the right operand of the update (//) operator
2026-08-09T16:02:49.0182260Z        >          at /nix/store/y44zhpzz9bmirqb2mp9v1gk61jy8a8nl-source/pkgs/stdenv/booter.nix:90:48:
2026-08-09T16:02:49.0182770Z        >            89|     # for the final stage.
2026-08-09T16:02:49.0183190Z        >            90|     { allowCustomOverrides = index == 1; } // (stageFun prevStage)
2026-08-09T16:02:49.0183590Z        >              |                                                ^
2026-08-09T16:02:49.0183940Z        >            91|   ) (lib.lists.reverseList stageFuns);
2026-08-09T16:02:49.0184240Z        >
2026-08-09T16:02:49.0184530Z        >        … while evaluating the option `allowUnfree':
2026-08-09T16:02:49.0184840Z        >
2026-08-09T16:02:49.0185270Z        >        … while evaluating definitions from `nixpkgs.config':
2026-08-09T16:02:49.0185640Z        >
2026-08-09T16:02:49.0185960Z        >        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
2026-08-09T16:02:49.0186350Z        >
2026-08-09T16:02:49.0186590Z        >        error: infinite recursion encountered
2026-08-09T16:02:49.0186880Z        >
2026-08-09T16:02:49.0187080Z        >
2026-08-09T16:02:49.0187320Z        > 😢 7/8 successful
2026-08-09T16:02:49.0187570Z        > error: Tests failed
2026-08-09T16:02:49.0187820Z        For full logs, run:
2026-08-09T16:02:49.0188180Z          nix log /nix/store/yxhajkkwamk21xpm5vdkwd5x19nv0kzn-config-nix-unit.drv
```
