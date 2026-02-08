From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: 9.9 -> 9.10
Date: Sun, 08 Feb 2026 19:30:42 +0000
Message-ID: <487081.c3868051076@nixpkgs.nixlore.dev>
In-Reply-To: <487081@nixpkgs.nixlore.dev>
References: <487081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487081#issuecomment-3868051076
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`coreutils-full` fails on staging with:

```
       last 25 log lines:
       > make[4]: *** [Makefile:24685: tests/dd/no-allocate.log] Hangup
       > make[4]: *** [Makefile:24685: tests/dd/stats.log] Hangup
       > make[4]: *** [Makefile:24685: tests/id/zero.log] Hangup
       > make[4]: *** [Makefile:24685: tests/mkdir/perm.log] Hangup
       > make[4]: *** [Makefile:24685: tests/du/long-sloop.log] Hangup
       > make[4]: *** [Makefile:24685: tests/mv/part-symlink.log] Hangup
       > Hangup                     "$@" >> "$log_file" 2>&1
       > make[4]: *** [Makefile:24685: tests/mv/update.log] Hangup
       > make[4]: *** [Makefile:24685: tests/readlink/can-m.log] Hangup
       > make[4]: *** [Makefile:24685: tests/tail/assert-2.log] Hangup
       > make[4]: *** [Makefile:24685: tests/touch/trailing-slash.log] Hangup
       > make[4]: *** [Makefile:24685: tests/truncate/truncate-owned-by-other.log] Hangup
       > make[4]: *** [Makefile:24685: tests/mkdir/writable-under-readonly.log] Hangup
       > make[4]: *** [Makefile:24685: tests/mkdir/smack-root.log] Hangup
       > make[4]: *** [Makefile:24685: tests/mv/hardlink-case.log] Hangup
       > make[4]: *** [Makefile:24685: tests/mv/sticky-to-xpart.log] Hangup
       > make[4]: *** [Makefile:24685: tests/mv/meta-to-xpart.log] Hangup
       > Hangup                     "$@" >> "$log_file" 2>&1
       > make[4]: *** [Makefile:24685: tests/ls/abmon-align.log] Hangup
       > make[4]: *** [Makefile:24685: tests/mv/mv-special-2.log] Hangup
       > make[4]: *** [Makefile:24685: tests/rm/one-file-system.log] Hangup
       > Hangup                     "$@" >> "$log_file" 2>&1
       > make[4]: *** [Makefile:24685: tests/misc/io-errors.log] Hangup
       > Hangup                     "$@" >> "$log_file" 2>&1
       > ./build-aux/test-driver: fork: Cannot allocate memory
       For full logs, run:
       	nix log /nix/store/g3s3yj60vxxhqic258ahnwdxfljdc1dj-coreutils-full-9.10.drv
```
