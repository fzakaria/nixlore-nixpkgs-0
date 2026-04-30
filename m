From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: Make a library
Date: Thu, 30 Apr 2026 15:40:50 +0000
Message-ID: <515095.c4353900871@nixpkgs.nixlore.dev>
In-Reply-To: <515095@nixpkgs.nixlore.dev>
References: <515095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515095#issuecomment-4353900871
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you!
I have the same issue here:
```
uilding '/nix/store/bpv4z6z2wx7lfj24a9zl2hw3apnckd6x-unit-generate-shutdown-ramfs.service.drv'...
note: keeping build directory "/nix/var/nix/builds/nix-2243876-2438523347/build"
error: Cannot build '/nix/store/glbg1yc75vwps9x6k5nfk6jgq6l2lxjd-nix-util-tests-run.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/hmfb1zbyd5l6r6cvxpj05js98632r0np-nix-util-tests-run
       Last 25 log lines:
       > [       OK ] NarTest/InvalidNarTest.throwsErrorMessage/1 (0 ms)
       > [ RUN      ] NarTest/InvalidNarTest.throwsErrorMessage/2
       > [       OK ] NarTest/InvalidNarTest.throwsErrorMessage/2 (0 ms)
       > [ RUN      ] NarTest/InvalidNarTest.throwsErrorMessage/3
       > [       OK ] NarTest/InvalidNarTest.throwsErrorMessage/3 (0 ms)
       > [ RUN      ] NarTest/InvalidNarTest.throwsErrorMessage/4
       > [       OK ] NarTest/InvalidNarTest.throwsErrorMessage/4 (0 ms)
       > [ RUN      ] NarTest/InvalidNarTest.throwsErrorMessage/5
       > [       OK ] NarTest/InvalidNarTest.throwsErrorMessage/5 (0 ms)
       > [ RUN      ] NarTest/InvalidNarTest.throwsErrorMessage/6
       > [       OK ] NarTest/InvalidNarTest.throwsErrorMessage/6 (0 ms)
       > [ RUN      ] NarTest/InvalidNarTest.throwsErrorMessage/7
       > [       OK ] NarTest/InvalidNarTest.throwsErrorMessage/7 (0 ms)
       > [----------] 8 tests from NarTest/InvalidNarTest (0 ms total)
       >
       > [----------] Global test environment tear-down
       > [==========] 689 tests from 131 test suites ran. (1676 ms total)
       > [  PASSED  ] 688 tests.
       > [  FAILED  ] 1 test, listed below:
       > [  FAILED  ] readLinkAt.works
       >
       >  1 FAILED TEST
       >   YOU HAVE 1 DISABLED TEST
       >
       > 
       For full logs, run:
         nix log /nix/store/glbg1yc75vwps9x6k5nfk6jgq6l2lxjd-nix-util-tests-run.drv
error: Cannot build '/nix/store/g9p1sxvs29g4b6r7yn94a2a4zk71i34q-nix-2.34.6.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6w0lar2djdq4jjw0wvkblvx7lghmnx2r-nix-2.34.6-man
         /nix/store/7fmkw9kcgn693bynakq4fk62ansrr05p-nix-2.34.6-dev
         /nix/store/rffyhx6b5fxa80vh88jxbc56hyb02cax-nix-2.34.6
         /nix/store/xdqxyqg2wc9yzv8p1qbicq8iq777sjrn-nix-2.34.6-doc
```
```
[----------] 1 test from readLinkAt
[ RUN      ] readLinkAt.works
unknown file: Failure
C++ exception with description "error: creating symlink from "/build/nix-5-4082002919/medium" -> 'xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx>

[  FAILED  ] readLinkAt.works (0 ms)
[----------] 1 test from readLinkAt (0 ms total)


```
