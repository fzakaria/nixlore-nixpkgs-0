From: "Martins3" <Martins3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crash-utility: init at 9.0.2
Date: Tue, 16 Jun 2026 09:00:53 +0000
Message-ID: <531858.c4716752647@nixpkgs.nixlore.dev>
In-Reply-To: <531858@nixpkgs.nixlore.dev>
References: <531858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531858#issuecomment-4716752647
X-GitHub-Login: Martins3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

selftest passed in x86_64 and aarch64：
```
🧀  ./result/bin/crash /home/martins3/data/tmp/vmcore /home/martins3/data/tmp/usr/lib/debug/lib/modules/xxx.aarch64/vmlinux

crash 9.0.2
Copyright (C) 2002-2026  Red Hat, Inc.
Copyright (C) 2004, 2005, 2006, 2010  IBM Corporation
Copyright (C) 1999-2006  Hewlett-Packard Co
Copyright (C) 2005, 2006, 2011, 2012  Fujitsu Limited
Copyright (C) 2006, 2007  VA Linux Systems Japan K.K.
Copyright (C) 2005, 2011, 2020-2024  NEC Corporation
Copyright (C) 1999, 2002, 2007  Silicon Graphics, Inc.
Copyright (C) 1999, 2000, 2001, 2002  Mission Critical Linux, Inc.
Copyright (C) 2015, 2021  VMware, Inc.
This program is free software, covered by the GNU General Public License,
and you are welcome to change it and/or distribute copies of it under
certain conditions.  Enter "help copying" to see the conditions.
This program has absolutely no warranty.  Enter "help warranty" for details.

GNU gdb (GDB) 16.2
Copyright (C) 2024 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "aarch64-unknown-linux-gnu".
Type "show configuration" for configuration details.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
/home/martins3/.gdbinit:2364: Error in sourced command file:
Scripting in the "Python" language is not supported in this copy of GDB.

      KERNEL: /home/martins3/data/tmp/usr/lib/debug/lib/modules/xxx/vmlinux
    DUMPFILE: /home/martins3/data/tmp/vmcore  [PARTIAL DUMP]
        CPUS: 8 [OFFLINE: 7]
        DATE: Tue Jun 16 14:49:02 CST 2026
      UPTIME: 00:01:25
LOAD AVERAGE: 0.44, 0.22, 0.09
       TASKS: 209
    NODENAME: nix
     RELEASE: xxx
     VERSION: #1 SMP Mon Jun 15 02:21:37 UTC 2026
     MACHINE: aarch64  (unknown Mhz)
      MEMORY: 4 GB
       PANIC: "Kernel panic - not syncing: sysrq triggered crash"
         PID: 5072
     COMMAND: "tee"
        TASK: ffff0000edb8a580  [THREAD_INFO: ffff0000edb8a580]
         CPU: 2
       STATE: TASK_RUNNING (PANIC)
```
