From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: 9.9 -> 9.10
Date: Mon, 09 Feb 2026 00:38:35 +0000
Message-ID: <487081.c3868697345@nixpkgs.nixlore.dev>
In-Reply-To: <487081@nixpkgs.nixlore.dev>
References: <487081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487081#issuecomment-3868697345
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like Hydra had this for the non-`full` variant https://hydra.nixos.org/build/321390620/nixlog/1. I had someone restart it, and that worked.

```
leak-fd.sh: skipped test: expensive: disabled by default
SKIP: tests/mv/leak-fd.sh
PASS: tests/mv/mv-exchange.sh
PASS: tests/mv/no-copy.sh
PASS: tests/mv/mv-n.sh
PASS: tests/mv/no-target-dir.sh
PASS: tests/mv/part-fail.sh
PASS: tests/dd/misc.sh
make[4]: *** Deleting file 'tests/readlink/can-m.log'
make[4]: *** Deleting file 'tests/readlink/can-f.log'
make[4]: *** Deleting file 'tests/readlink/can-e.log'
make[4]: *** Deleting file 'tests/mv/update.log'
make[4]: *** Deleting file 'tests/mv/trailing-slash.log'
make[4]: *** Deleting file 'tests/mv/to-symlink.log'
make[4]: *** Deleting file 'tests/mv/symlink-onto-hardlink-to-self.log'
make[4]: *** Deleting file 'tests/mv/symlink-onto-hardlink.log'
make[4]: *** Deleting file 'tests/mv/perm-1.log'
make[4]: *** Deleting file 'tests/mv/partition-perm.log'
make[4]: *** Deleting file 'tests/mv/part-symlink.log'
make[4]: *** Deleting file 'tests/mv/part-rename.log'
make[4]: *** Deleting file 'tests/mv/part-hardlink.log'
make[4]: *** Deleting file 'tests/mv/mv-special-1.log'
make[4]: *** Deleting file 'tests/ls/abmon-align.log'
make[4]: *** Deleting file 'tests/dd/stats.log'
Hangup                     "$@" >> "$log_file" 2>&1make[4]: *** Deleting file 'tests/tail/retry.log'

make[4]: *** Deleting file 'tests/misc/usage_vs_refs.log'
make[4]: *** Deleting file 'tests/misc/usage_vs_getopt.log'
make[4]: *** Deleting file 'tests/timeout/timeout-large-parameters.log'
make[4]: *** Deleting file 'tests/timeout/timeout.log'
make[4]: *** Deleting file 'tests/tail/overlay-headers.log'
make[4]: *** [Makefile:24685: tests/readlink/multi.log] Hangup
make[4]: *** [Makefile:24685: tests/readlink/rl-1.log] Hangup
HangupHangup                                          "$@" >> "$log_file" 2>&1"$@" >> "$log_file" 2>&1

make[4]: *** [Makefile:24685: tests/readlink/can-m.log] Hangup
make[4]: *** [Makefile:24685: tests/mv/perm-1.log] Hangup
make[4]: *** [Makefile:24685: tests/mv/trailing-slash.log] Hangup
make[4]: *** [Makefile:24685: tests/mv/update.log] Hangup
make[4]: *** [Makefile:24685: tests/readlink/can-e.log] Hangup
make[4]: *** [Makefile:24685: tests/ls/abmon-align.log] Hangup
make[4]: *** [Makefile:24685: tests/mv/mv-special-1.log] Hangup
make[4]: *** [Makefile:24685: tests/mv/part-rename.log] Hangup
make[1]: *** [Makefile:24419: check-recursive] Hangup
make[4]: *** [Makefile:24685: tests/misc/usage_vs_getopt.log] Hangup
make[4]: *** [Makefile:24685: tests/dd/stats.log] Hangup
make[4]: *** [Makefile:24685: tests/tail/retry.log] Hangup
make[4]: *** [Makefile:24685: tests/tail/overlay-headers.log] Hangup
make[4]: *** [Makefile:24685: tests/mv/part-hardlink.log] Hangup
make[4]: *** [Makefile:24685: tests/mv/part-symlink.log] Hangup
make[4]: *** [Makefile:24685: tests/mv/partition-perm.log] Hangup
make[4]: *** [Makefile:24685: tests/mv/symlink-onto-hardlink.log] Hangup
make[4]: *** [Makefile:24685: tests/mv/to-symlink.log] Hangup
make[4]: *** [Makefile:24685: tests/readlink/can-f.log] Hangup
Hangupmake[4]: *** [Makefile:24685: tests/timeout/timeout.log] Hangup
                     "$@" >> "$log_file" 2>&1
make[4]: *** [Makefile:24685: tests/timeout/timeout-large-parameters.log] Hangup
make[4]: *** [Makefile:24685: tests/mv/symlink-onto-hardlink-to-self.log] Hangup
make[3]: *** [Makefile:24668: check-TESTS] Hangup
Hangup                     "$@" >> "$log_file" 2>&1
Hangup                     "$@" >> "$log_file" 2>&1make[4]: *** [Makefile:24685: tests/misc/usage_vs_refs.log] Hangup

Hangup                     "$@" >> "$log_file" 2>&1
```
