From: "kaimanhub" <kaimanhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nix on aarch64-darwin (all nix versions probably)
Date: Thu, 08 Jan 2026 10:00:59 +0000
Message-ID: <476794.c3723113423@nixpkgs.nixlore.dev>
In-Reply-To: <476794@nixpkgs.nixlore.dev>
References: <476794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476794#issuecomment-3723113423
X-GitHub-Login: kaimanhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve tried, but it’s not working.
I was using version 2.28, and the test is still failing.
I’ll try to fix that patch today.
```
error: builder for '/nix/store/w34am3jyv3hpycrkfv6nzs6hx519m3yg-nix-2.28.5.drv' failed with exit code 1;
       last 25 log lines:
       > 183/197 nix-functional-tests:local-overlay-store / bad-uris                          SKIP            1.11s   exit status 77
       > 184/197 nix-functional-tests:local-overlay-store / delete-refs                       SKIP            1.09s   exit status 77
       > 185/197 nix-functional-tests:local-overlay-store / delete-duplicate                  SKIP            1.15s   exit status 77
       > 186/197 nix-functional-tests:local-overlay-store / gc                                SKIP            1.18s   exit status 77
       > 187/197 nix-functional-tests:local-overlay-store / verify                            SKIP            1.08s   exit status 77
       > 188/197 nix-functional-tests:ca / build                                              OK             166.15s
       > 189/197 nix-functional-tests:local-overlay-store / optimise                          SKIP            0.76s   exit status 77
       > 190/197 nix-functional-tests:local-overlay-store / stale-file-handle                 SKIP            0.70s   exit status 77
       > 191/197 nix-functional-tests:flakes / shebang                                        OK             13.89s
       > 192/197 nix-functional-tests:git-hashing / simple                                    OK              6.44s
       > 193/197 nix-functional-tests:git-hashing / fixed                                     OK              6.68s
       > 194/197 nix-functional-tests:flakes / flakes                                         OK             43.68s
       > 195/197 nix-functional-tests:ca / signatures                                         OK             88.46s
       > 196/197 nix-functional-tests:flakes / non-flake-inputs                               OK             17.19s
       > 197/197 nix-functional-tests:ca / substitute                                         OK             86.12s
       >
       > Summary of Failures:
       >
       > 154/197 nix-functional-tests:ca / nix-shell                                 FAIL           80.68s   exit status 1
       >
       > Ok:                161
       > Fail:              1
       > Skipped:           35
       >
       > Full log written to /private/tmp/nix-build-nix-2.28.5.drv-0/source/build/meson-logs/testlog.txt
       For full logs, run 'nix log /nix/store/w34am3jyv3hpycrkfv6nzs6hx519m3yg-nix-2.28.5.drv'.
error: 1 dependencies of derivation '/nix/store/cwljikypm2wqi1r4405vdlccb9nc9gha-cachix-1.9.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3l7s1sca2n5ss6jdryfiz3pp5y99mwh7-cachix-1.9.1-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i600wbmijmp4899mf2c3q17fcxbi5l4k-home-manager-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7hpq4xxqmws01mi5yb6bgcalk3w8f5g4-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/va1hx12iz1dqgc8505jiwmk2ii051ivd-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1mqnffnvs5yndjk9bx516dlyn8ca72cg-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n3cdjpyki9jdjck551jv0k3kcnr1ckqi-home-manager-generation.drv' failed to build
```
