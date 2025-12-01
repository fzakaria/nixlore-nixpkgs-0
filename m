From: "numkem" <numkem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin-media-player: 1.12.0 -> ???
Date: Mon, 01 Dec 2025 14:46:41 +0000
Message-ID: <465340.c3596946897@nixpkgs.nixlore.dev>
In-Reply-To: <465340@nixpkgs.nixlore.dev>
References: <465340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465340#issuecomment-3596946897
X-GitHub-Login: numkem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This build doesn't work for me. It does build but the app won't start:

```
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Slot for host command missing, or has incorrect signature!
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switchedDetected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
 to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Unhandled FatalException: Failed to parse application engine script.
Received signal 6
#0 0x7faa6929f595 base::debug::CollectStackTrace()
#1 0x7faa69284601 base::debug::StackTrace::StackTrace()
#2 0x7faa6929fc96 base::debug::(anonymous namespace)::StackDumpSignalHandler()
#3 0x7faa608a49c0 (/nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib/libc.so.6+0x419bf)
#4 0x7faa608ffaac __pthread_kill_implementation
#5 0x7faa608a490e __GI_raise
#6 0x7faa6088b942 __GI_abort
#7 0x5602ced02d4b qtMessageOutput()
#8 0x7faa60ef40fb qt_message_print()
#9 0x7faa60ef558e qt_message()
#10 0x7faa60e9fd65 QMessageLogger::fatal()
#11 0x5602cecf97d1 main.cold
#12 0x7faa6088d4d8 __libc_start_call_main
#13 0x7faa6088d59b __libc_start_main_alias_2
#14 0x5602ced110a5 _start
  r8: 0000000000000000  r9: 0000000000000000 r10: 0000000000000008 r11: 0000000000000246
 r12: 00007faa52e8c380 r13: 00007fff52371a20 r14: 0000000000000006 r15: 0000000000000000
  di: 0000000000037d3e  si: 0000000000037d3e  bp: 00007fff523718d0  bx: 0000000000037d3e
  dx: 0000000000000006  ax: 0000000000000000  cx: 00007faa608ffaac  sp: 00007fff52371890
  ip: 00007faa608ffaac efl: 0000000000000246 cgf: 002b000000000033 erf: 0000000000000000
 trp: 0000000000000000 msk: 0000000000000000 cr2: 0000000000000000
[end of stack trace]
fish: Job 1, 'jellyfinmediaplayer' terminated by signal SIGABRT (Abort)
```
