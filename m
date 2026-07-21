From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcron: 1.2.1 -> 1.2.3
Date: Tue, 21 Jul 2026 00:34:18 +0000
Message-ID: <543593.c5028820355@nixpkgs.nixlore.dev>
In-Reply-To: <543593@nixpkgs.nixlore.dev>
References: <543593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543593#issuecomment-5028820355
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 543593`
Commit: `c451918319685ee460a3a2b61aa054391bfa4a0d`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- mcron

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mcron

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- mcron

---

mcron
<pre>checking name of deny file... /var/cron/deny
checking name of PID file... /var/run/cron.pid
checking directory to hold temporary files... /tmp
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating pre-inst-env
config.status: creating doc/config.texi
config.status: creating Makefile
config.status: creating src/mcron/config.scm.in
config.status: executing depfiles commands
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/c9mv5v53f7vy3wd00ah0f77k509mzmn7-bash-5.3p15/bin/bash
  GEN      bin/crontab-access.c
  CC       bin/crontab-access.o
  CCLD     bin/crontab-access
/nix/store/b01rwyg0ii5v8r50yrikcs5af64x0v0q-binutils-2.46/bin/ld.bfd: cannot find -lc: No such file or directory
/nix/store/b01rwyg0ii5v8r50yrikcs5af64x0v0q-binutils-2.46/bin/ld.bfd: have you installed the static version of the c library ?
collect2: error: ld returned 1 exit status
make: *** [Makefile:838: bin/crontab-access] Error 1</pre>

---

mcron
<pre>checking name of deny file... /var/cron/deny
checking name of PID file... /var/run/cron.pid
checking directory to hold temporary files... /tmp
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating pre-inst-env
config.status: creating doc/config.texi
config.status: creating Makefile
config.status: creating src/mcron/config.scm.in
config.status: executing depfiles commands
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
build flags: SHELL=/nix/store/8m76s9lqyh1if0vi3vrg6rwc2jl9lbrk-bash-5.3p15/bin/bash
  GEN      bin/crontab-access.c
  CC       bin/crontab-access.o
  CCLD     bin/crontab-access
/nix/store/ish1bk0q1b1c4hgdg7swr102p4rfn4az-binutils-2.46/bin/ld.bfd: cannot find -lc: No such file or directory
/nix/store/ish1bk0q1b1c4hgdg7swr102p4rfn4az-binutils-2.46/bin/ld.bfd: have you installed the static version of the c library ?
collect2: error: ld returned 1 exit status
make: *** [Makefile:838: bin/crontab-access] Error 1</pre>

---

mcron
<pre>checking name of allow file... /var/cron/allow
checking name of deny file... /var/cron/deny
checking name of PID file... /var/run/cron.pid
checking directory to hold temporary files... /tmp
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating pre-inst-env
config.status: creating doc/config.texi
config.status: creating Makefile
config.status: creating src/mcron/config.scm.in
config.status: executing depfiles commands
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
build flags: SHELL=/nix/store/n51n6xlxqwf2i95k5v6pi4z1862ikfg5-bash-5.3p15/bin/bash
  GEN      bin/crontab-access.c
  CC       bin/crontab-access.o
  CCLD     bin/crontab-access
ld: library not found for -lcrt0.o
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:838: bin/crontab-access] Error 1</pre>
