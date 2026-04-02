From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/77] staging-nixos merge for 2026-04-02
Date: Thu, 02 Apr 2026 14:36:56 +0000
Message-ID: <506019.c4178363138@nixpkgs.nixlore.dev>
In-Reply-To: <506019@nixpkgs.nixlore.dev>
References: <506019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506019#issuecomment-4178363138
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: Cannot build '/nix/store/idk9ckjx6a3y9wsxrwq5xi54rjs9kiyz-nix-functional-tests-2.31.3+1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/xxmd3d2b8fn98ldqdpp3zfbd3aw4g558-nix-functional-tests-2.31.3+1
       Last 25 log lines:
       >
       > 188/201 local-overlay-store - nix-functional-tests:delete-refs                       OK              0.81s
       > 189/201 flakes - nix-functional-tests:non-flake-inputs                               OK              1.54s
       > 190/201 main - nix-functional-tests:fixed                                            OK              8.12s
       > 191/201 ca - nix-functional-tests:nix-copy                                           OK              4.10s
       > 192/201 main - nix-functional-tests:help                                             SKIP            4.71s   exit status 77
       > 193/201 ca - nix-functional-tests:signatures                                         OK              3.99s
       > 194/201 main - nix-functional-tests:lang                                             OK              8.71s
       > 195/201 flakes - nix-functional-tests:flakes                                         OK              4.42s
       > 196/201 main - nix-functional-tests:gc-auto                                          OK             10.36s
       > 197/201 main - nix-functional-tests:fetchMercurial                                   OK             10.57s
       > 198/201 git-hashing - nix-functional-tests:fixed                                     OK              4.25s
       > 199/201 flakes - nix-functional-tests:mercurial                                      OK              6.80s
       > 200/201 main - nix-functional-tests:binary-cache-build-remote                        OK             11.69s
       > 201/201 ca - nix-functional-tests:concurrent-builds                                  OK             15.16s
       >
       > Summary of Failures:
       >
       > 187/201 local-overlay-store - nix-functional-tests:stale-file-handle        FAIL            0.69s   exit status 1
       >
       > Ok:                193
       > Fail:              1
       > Skipped:           7
       >
       > Full log written to /build/source-patched-source/tests/functional/build/meson-logs/testlog.txt
       For full logs, run:
         nix log /nix/store/idk9ckjx6a3y9wsxrwq5xi54rjs9kiyz-nix-functional-tests-2.31.3+1.drv
```
