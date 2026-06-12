From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 2.1.4 -> 2.1.5
Date: Fri, 12 Jun 2026 15:26:05 +0000
Message-ID: <530797.c4692658342@nixpkgs.nixlore.dev>
In-Reply-To: <530797@nixpkgs.nixlore.dev>
References: <530797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530797#issuecomment-4692658342
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: Cannot build '/nix/store/m81g546hvdf242g56bw7jvmmgnd6k2i9-fwupd-2.1.5.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/6j799q04m2hi75yydfsm97pv207nc7dk-fwupd-2.1.5-debug
         /nix/store/8b1ysfzzzbg9h7gwhmz6j22jyc5fqps8-fwupd-2.1.5
         /nix/store/915h93bv153qfn0ynaa7266bkji15k58-fwupd-2.1.5-installedTests
         /nix/store/i5ym1jcp5kzlifn5rm1q8xb0phx7zn3h-fwupd-2.1.5-lib
         /nix/store/iyslp3f25713skxbj8r6pvxz58fnfq1d-fwupd-2.1.5-man
         /nix/store/l3njyzcsrw92w8w3n7d05q1vx37va4wj-fwupd-2.1.5-devdoc
         /nix/store/vjw8ya86ss3arz01y86p6npylmgyfz7j-fwupd-2.1.5-dev
       Last 25 log lines:
       > # FuPlugin-DEBUG: composite_cleanup(test)
       > # FuDeviceList-INFO: no replug or re-enumerate required
       > # FuIdle-DEBUG: uninhibiting: timeout,signals by update
       > # FuIdle-DEBUG: now inhibited: none
       > # FuEngine-DEBUG: clearing device-changed allowlist as transaction done
       > not ok /fwupd/engine/multiple-releases - ERROR:../src/fu-engine-test.c:2135:fu_engine_multiple_rels_func: assertion failed (error == NULL): Failed to open file “/proc/cmdline”: Permission denied (g-file-error-quark, 2)
       > Bail out!
       > stderr:
       > **
       > ERROR:../src/fu-engine-test.c:2135:fu_engine_multiple_rels_func: assertion failed (error == NULL): Failed to open file “/proc/cmdline”: Permission denied (g-file-error-quark, 2)
       >
       >
       > 130/132 fwupd:fu-device-list-test                              OK              0.22s
       > 131/132 fwupd:fu-history-test                                  OK              0.28s
       > 132/132 fwupd:fu-jcat-test                                     OK              0.85s
       >
       > Summary of Failures:
       >
       > 125/132 fwupd:fu-engine-gtypes-test                   FAIL            0.08s   killed by signal 6 SIGABRT
       > 129/132 fwupd:fu-engine-test                          FAIL            0.19s   killed by signal 6 SIGABRT
       >
       > Ok:                130
       > Fail:              2
       >
       > Full log written to /build/source/build/meson-logs/testlog.txt
       For full logs, run:
         nix log /nix/store/m81g546hvdf242g56bw7jvmmgnd6k2i9-fwupd-2.1.5.drv
```
