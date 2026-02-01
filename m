From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skim: 0.20.5 -> 2.0.1
Date: Sun, 01 Feb 2026 14:08:13 +0000
Message-ID: <485765.c3831104512@nixpkgs.nixlore.dev>
In-Reply-To: <485765@nixpkgs.nixlore.dev>
References: <485765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485765#issuecomment-3831104512
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried a lot of things but wasn't able to make the `checkPhase` work. There is only at least 1 failing test even if I disable it.

Tests:
```

error: test run failed                                      
error: Cannot build '/nix/store/0wmvp37isbdl7si7gg20ffwf5dlsjlv7-skim-2.0.0.drv'.
       Reason: builder failed with exit code 100.
       Output paths:
         /nix/store/hk3sp5ckdn03rihmr02cad00b2fm48z4-skim-2.0.0
         /nix/store/sz6h4pn2h36clfc9452vbnmwfx8ifmy2-skim-2.0.0-man
         /nix/store/zl0v6gkw90wxyb1720kjb7dj6m1vsqjj-skim-2.0.0-vim
       Last 25 log lines:
       >
       >
       >      Running [ 00:00:02]  372/373: 1 running, 371 passed, 1 failed, 0 skipped
       >              [ 00:00:01] skim::unix opt_multiple_flags_basic
       >
       >
       >
       >
       >
       >
       >
       >         PASS [   1.062s] skim::unix opt_multiple_flags_basic
       > ------------
       >      Summary [   2.742s] 373 tests run: 372 passed, 1 failed, 0 skipped
       >  TRY 10 FAIL [   0.124s] skim::preview preview_nul_char
       >      Running [ 00:00:02]  373/373: 1 running, 371 passed, 1 failed, 0 skipped
       >              [ 00:00:01] skim::unix opt_multiple_flags_basic
       >
       >
       >
       >
       >
       >
       >
       > error: test run failed                                      
       For full logs, run:
         nix log /nix/store/0wmvp37isbdl7si7gg20ffwf5dlsjlv7-skim-2.0.0.drv

```
