From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: drkonqi: "auto-loading has been declined by your `auto-load safe-path'" and "NoBuildIdException"
Date: Tue, 16 Sep 2025 20:49:06 +0000
Message-ID: <443565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443565
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The KDE crash reporter fails to generate a backtrace and points me to a log containing two issues that stick out to me:
* Multiple instances of "auto-loading has been declined by your `auto-load safe-path'"
* "NoBuildIdException: No build id found in core image" for `libaccounts-glib.so.0`

Can and should these be fixed in NixOS?

### Steps to reproduce

I crashed KMail, DrKonqi opened, but could not generate a stack trace.

### Expected behaviour

DrKonqi submits stack traces and bug reports to KDE

### Screenshots

_No response_

### Relevant log output

```console
Starting debugger /nix/store/fznjca5g4iw1jqj1byfc91m40ln5wpgp-gdb-host-cpu-only-16.3/bin/gdb --nw --nx --batch --init-eval-command=set debuginfod enabled on --command=/tmp/drkonqi.ZCoLCN --command=/tmp/drkonqi.fNlIno --core=/tmp/drkonqi-core.iehQIg/core /nix/store/vdhhha6f94d9r57l8jhamvijhsf4lfxz-kmail-25.08.1/bin/.kmail-wrapped

warning: Can't open file /dev/shm/.org.chromium.Chromium.hcxQfA (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.PMRv20 (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.UpizcE (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.tlMtY9 (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.OTCSBQ (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.prQuXH (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.D7F2h8 (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.sE6Lz2 (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.GJeXiK (deleted) during file-backed mapping note processing

warning: Can't open file /memfd:wayland-shm (deleted) during file-backed mapping note processing

warning: Can't open file /memfd:JSVMStack:QtQml (deleted) during file-backed mapping note processing

warning: Can't open file /memfd:JSGCHeap:QtQml (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.mG3FlZ (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.wBR2E8 (deleted) during file-backed mapping note processing

warning: Can't open file /memfd:sljit (deleted) during file-backed mapping note processing

warning: Can't open file /memfd:unknown-usage:QtQml (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.BjnS2h (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.1sRJ8o (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.l2VglY (deleted) during file-backed mapping note processing

warning: Can't open file /memfd:kwin-dmabuf-feedback-table (deleted) during file-backed mapping note processing
[New LWP 5817]
[New LWP 5864]
[New LWP 5818]
[New LWP 5815]
[New LWP 5866]
[New LWP 5865]
[New LWP 5869]
[New LWP 5876]
[New LWP 5877]
[New LWP 5816]
[New LWP 5863]
[New LWP 5868]
[New LWP 5880]
[New LWP 5881]
[New LWP 5915]
[New LWP 5914]
[New LWP 5867]
[New LWP 5882]
[New LWP 5925]
[New LWP 5913]
[New LWP 5978]
[New LWP 5878]
[New LWP 5932]
[New LWP 5892]
[New LWP 5927]
[New LWP 5916]
[New LWP 5883]
[New LWP 5917]
[New LWP 5955]
[New LWP 5907]
[New LWP 5934]
[New LWP 5964]
[New LWP 5918]
[New LWP 5879]
[New LWP 12002]
[New LWP 6020]
[New LWP 5979]
[New LWP 12018]
[New LWP 12003]
[New LWP 5929]
[New LWP 5926]
[New LWP 5928]
[New LWP 5931]
[New LWP 5930]
[New LWP 5952]
[New LWP 5951]
[New LWP 5953]
[New LWP 5954]
[New LWP 5956]
[New LWP 5965]
[New LWP 5963]
[New LWP 5970]
[New LWP 5966]
[New LWP 5933]
[New LWP 5974]
[New LWP 5967]
[New LWP 5968]
[New LWP 5969]
[New LWP 5976]
[New LWP 5980]
[New LWP 5981]
[New LWP 5982]
[New LWP 5984]
[New LWP 5983]
[New LWP 5986]
[New LWP 5985]
[New LWP 5977]
[New LWP 5987]
[New LWP 5991]
[New LWP 6019]
[New LWP 6018]
[New LWP 6021]
[New LWP 6032]
[New LWP 6041]
[New LWP 12001]
[New LWP 12000]
[New LWP 12006]
[New LWP 12007]
[New LWP 12158]
[New LWP 12017]
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/libthread_db.so.1".
Core was generated by `/run/current-system/sw/bin/kmail -qwindowtitle KMail'.
Program terminated with signal SIGABRT, Aborted.
#0  0x00007f174609caac in __pthread_kill_implementation () from /nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/libc.so.6
[Current thread is 1 (Thread 0x7f17359ff6c0 (LWP 5817))]
warning: File "/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0.8400.4-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load:/nix/store/41ym1jm1b7j3rhglk82gwg9jml26z1km-gcc-14.3.0-lib".
To enable execution of this file add
	add-auto-load-safe-path /nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0.8400.4-gdb.py
line to your configuration file "/home/dschridde/.config/gdb/gdbinit".
To completely disable this security protection add
	set auto-load safe-path /
line to your configuration file "/home/dschridde/.config/gdb/gdbinit".
For more information about this security protection see the
"Auto-loading safe path" section in the GDB manual.  E.g., run from the shell:
	info "(gdb)Auto-loading safe path"
warning: File "/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libglib-2.0.so.0.8400.4-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load:/nix/store/41ym1jm1b7j3rhglk82gwg9jml26z1km-gcc-14.3.0-lib".
Traceback (most recent call last):
  File "/nix/store/y1l2dx8m64vxkzc48b0f6di6mnqrlhgm-drkonqi-6.4.5/share/drkonqi/gdb/python/gdb_preamble/preamble.py", line 813, in print_preamble
    print_preamble_internal()
    ~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/y1l2dx8m64vxkzc48b0f6di6mnqrlhgm-drkonqi-6.4.5/share/drkonqi/gdb/python/gdb_preamble/preamble.py", line 784, in print_preamble_internal
    resolve_modules()
    ~~~~~~~~~~~~~~~^^
  File "/nix/store/y1l2dx8m64vxkzc48b0f6di6mnqrlhgm-drkonqi-6.4.5/share/drkonqi/gdb/python/gdb_preamble/preamble.py", line 779, in resolve_modules
    image = CoreImage(line)
  File "/nix/store/y1l2dx8m64vxkzc48b0f6di6mnqrlhgm-drkonqi-6.4.5/share/drkonqi/gdb/python/gdb_preamble/preamble.py", line 747, in __init__
    raise NoBuildIdException(f'No build id found in core image: {eu_unstrip_line}')
NoBuildIdException: No build id found in core image: 0x7f15f35f9000+0x20188 - /nix/store/s6zszvabvijfgiaqsxlfz9jnsmsb9v56-libaccounts-glib-1.27/lib/libaccounts-glib.so.0 - libaccounts-glib.so.0
No build id found in core image: 0x7f15f35f9000+0x20188 - /nix/store/s6zszvabvijfgiaqsxlfz9jnsmsb9v56-libaccounts-glib-1.27/lib/libaccounts-glib.so.0 - libaccounts-glib.so.0
Sentry is attempting to send 2 pending events
Waiting up to 30 seconds
Press Ctrl-C to quit
Debugging ended with exit code '1' and exit status 'NormalExit'
```

### Additional context

The log messages also appear in e.g. https://github.com/NixOS/nixpkgs/issues/442630, but that issue appears unrelated to DrKonqi not working.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.7, NixOS, 25.11 (Xantusia), 25.11.20250913.c23193b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/lvwgkdy9nrki8qcrdsqnpfrk7562m1dc-source`

### Notify maintainers

@ilya-fedin @K900 @LunNova @mjm @NickCao @SuperSandro2000 @ttuegel

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/443565
