From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtapi: fix build with gcc 15
Date: Fri, 22 May 2026 15:56:44 +0000
Message-ID: <523024.c4520280332@nixpkgs.nixlore.dev>
In-Reply-To: <523024@nixpkgs.nixlore.dev>
References: <523024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523024#issuecomment-4520280332
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523024`
Commit: [`585063e202eac73267bc415d5f74a5b05e7c3cf9`](https://github.com/NixOS/nixpkgs/commit/585063e202eac73267bc415d5f74a5b05e7c3cf9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/585063e202eac73267bc415d5f74a5b05e7c3cf9..pull/523024/head))
Merge: [`9c906031f8bb0a962b21dd6050ae5aa17da6d0a6`](https://github.com/NixOS/nixpkgs/commit/9c906031f8bb0a962b21dd6050ae5aa17da6d0a6)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/26289373376

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libtapi
- libtapi.bin
- libtapi.dev

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- libtapi
- libtapi.bin
- libtapi.dev

---

Error logs: `aarch64-linux`

libtapi
<pre>      |                   ^~~~~~~~~~~~~~~
/build/source/clang/include/clang/Basic/TokenKinds.h:26:16: note: in definition of macro &#x27;TOK&#x27;
   26 | #define TOK(X) X,
      |                ^
/build/source/clang/include/clang/Basic/TokenKinds.def:758:30: note: in expansion of macro &#x27;KEYWORD&#x27;
  758 | #define KEYWORD_ATTRIBUTE(X) KEYWORD(X, KEYALL)
      |                              ^~~~~~~
/build/source/build/tools/clang/include/clang/Basic/AttrTokenKinds.inc:9:1: note: in expansion of macro &#x27;KEYWORD_ATTRIBUTE&#x27;
    9 | KEYWORD_ATTRIBUTE(__arm_streaming)
      | ^~~~~~~~~~~~~~~~~
/build/source/build/tools/clang/include/clang/Basic/AttrTokenKinds.inc: In function &#x27;constexpr bool clang::tok::isRegularKeywordAttribute(TokenKind)&#x27;:
/build/source/clang/include/clang/Basic/TokenKinds.h:112:44: error: &#x27;kw___arm_streaming&#x27; is not a member of &#x27;clang::tok&#x27;
  112 | #define KEYWORD_ATTRIBUTE(X) || (K == tok::kw_##X)
      |                                            ^~~
/build/source/build/tools/clang/include/clang/Basic/AttrTokenKinds.inc:9:1: note: in expansion of macro &#x27;KEYWORD_ATTRIBUTE&#x27;
    9 | KEYWORD_ATTRIBUTE(__arm_streaming)
      | ^~~~~~~~~~~~~~~~~
[1087/2002] Building CXX object lib/Transforms/Scalar/CMakeFiles/LLVMScalarOpts.dir/WarnMissedTransforms.cpp.o
[1088/2002] Building CXX object lib/Transforms/Scalar/CMakeFiles/LLVMScalarOpts.dir/SimpleLoopUnswitch.cpp.o
ninja: build stopped: subcommand failed.</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- alist

  :x: 10 packages failed to build:

- borgmatic
- borgmatic.dist
- celeste
- gtk-frdp
- moosefs
- prometheus-borgmatic-exporter
- prometheus-borgmatic-exporter.dist
- qemu-python-utils
- qemu-python-utils.dist
- resticprofile

  :white_check_mark: 93 packages built:

- _9pfs
- adbfs-rootless
- afflib
- afuse
- android-file-transfer
- apfs-fuse
- archivemount
- autopsy
- avfs
- backrest
- bindfs
- binwalk
- borgbackup
- borgbackup.dist
- borgbackup.doc
- borgbackup.man
- boxfs
- btfs
- chickenPackages_5.chickenEggs.fuse
- copyparty-min
- copyparty-min.dist
- cryfs
- cryptor
- curlftpfs
- darling-dmg
- dislocker
- dpt-rp1-py
- dpt-rp1-py.dist
- emborg (python313Packages.emborg)
- emborg.dist (python313Packages.emborg.dist)
- exfat
- exfat.man
- ext4fuse
- fuse (fuse2, macfuse-stubs)
- fuse-archive
- fuse-ext2
- fuse3
- ghidra-extensions.ghidraninja-ghidra-scripts
- git-annex-remote-rclone
- gocryptfs
- httpfs2
- ifuse
- jmtpfs
- libbde
- libtapi
- libtapi.bin
- libtapi.dev
- megacmd
- mp3fs
- ntfs3g (ntfsprogs)
- ntfs3g.dev (ntfsprogs.dev)
- ntfs3g.doc (ntfsprogs.doc)
- ntfs3g.man (ntfsprogs.man)
- openlist
- pfsshell
- plakar
- prometheus-restic-exporter
- python313Packages.fusepy
- python313Packages.fusepy.dist
- python313Packages.htmllistparse
- python313Packages.htmllistparse.dist
- python313Packages.llfuse
- python313Packages.llfuse.dist
- python313Packages.rclone-python
- python313Packages.rclone-python.dist
- python314Packages.emborg
- python314Packages.emborg.dist
- python314Packages.fusepy
- python314Packages.fusepy.dist
- python314Packages.htmllistparse
- python314Packages.htmllistparse.dist
- python314Packages.llfuse
- python314Packages.llfuse.dist
- python314Packages.rclone-python
- python314Packages.rclone-python.dist
- rclone
- rclone.man
- redu
- restic
- restique
- romdirfs
- s3backer
- s3fs
- sleuthkit
- sqlar
- squashfuse
- sshfs (sshfs-fuse)
- sshfs.man (sshfs-fuse.man)
- svnfs
- telepresence2
- wdfs
- wiimms-iso-tools
- wimlib

---

Error logs: `x86_64-darwin`

borgmatic
<pre>            f&quot;  Received call:\t{_format_args(name, arguments)}\n&quot;
        )
        if saved_expectations:
            error_msg += &quot;\n&quot;.join(
                f&quot;  Expected call[{index}]:\t{_format_args(name, expectation._args)}&quot;
                for index, expectation in enumerate(saved_expectations, 1)
            )
&gt;       raise MethodSignatureError(error_msg)
E       flexmock.exceptions.MethodSignatureError: Arguments for call interpret_exit_code did not match expectations:
E         Received call:	interpret_exit_code([&#x27;sleep&#x27;, &#x27;2&#x27;], -9, &quot;borg&quot;, None)
E         Expected call[1]:	interpret_exit_code(command=[&#x27;sleep&#x27;, &#x27;2&#x27;], exit_code=None, borg_local_path=&quot;borg&quot;, borg_exit_codes=None)
E         Expected call[2]:	interpret_exit_code(command=[&#x27;grep&#x27;], exit_code=2, borg_local_path=&quot;borg&quot;, borg_exit_codes=None)

/nix/store/xs5aqrgqq416v2q2zzzvdzjdmj84qvkx-python3.13-flexmock-0.13.0/lib/python3.13/site-packages/flexmock/_api.py:523: MethodSignatureError
------------------------------ Captured log call -------------------------------
INFO     None::0 Usage: grep [OPTION]... PATTERNS [FILE]...
INFO     None::0 Try &#x27;grep --help&#x27; for more information.
=========================== short test summary info ============================
FAILED tests/integration/test_execute.py::test_log_outputs_kills_other_processes_and_returns_when_one_exits_with_warning - flexmock.exceptions.MethodSignatureError: Arguments for call interpret_exit...
================ 1 failed, 2606 passed, 2 deselected in 22.36s =================</pre>

gtk-frdp
<pre> 1691 |         g_warning (&quot;Content of a directory was requested!&quot;);
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../src/frdp-channel-clipboard.c:1618:41: note: initialize the variable &#x27;stream&#x27; to silence this warning
 1618 |   GFileInputStream               *stream;
      |                                         ^
      |                                          = NULL
../src/frdp-channel-clipboard.c:1736:47: warning: incompatible pointer types passing &#x27;struct fuse_entry_param *&#x27; to parameter of type &#x27;const struct fuse_darwin_entry_param *&#x27; [-Wincompatible-pointer-types]
 1736 |           fuse_reply_entry (request-&gt;request, &amp;entry);
      |                                               ^~~~~~
/nix/store/8064r5v7f7cqz4mipcs71zkvbx59k084-macfuse-stubs-5.1.3/include/fuse3/fuse_lowlevel.h:1495:2: note: passing argument to parameter here
 1495 |         fuse_reply_entry,
      |         ^
../src/frdp-channel-clipboard.c:1744:46: warning: incompatible pointer types passing &#x27;struct stat *&#x27; to parameter of type &#x27;const struct fuse_darwin_attr *&#x27; [-Wincompatible-pointer-types]
 1744 |           fuse_reply_attr (request-&gt;request, &amp;attr, 1);
      |                                              ^~~~~
/nix/store/8064r5v7f7cqz4mipcs71zkvbx59k084-macfuse-stubs-5.1.3/include/fuse3/fuse_lowlevel.h:1538:2: note: passing argument to parameter here
 1538 |         fuse_reply_attr,
      |         ^
11 warnings generated.
ninja: build stopped: subcommand failed.</pre>

moosefs
<pre># TOTAL: 5
# PASS:  3
# SKIP:  0
# XFAIL: 0
# FAIL:  2
# XPASS: 0
# ERROR: 0
============================================================================
See mfstests/test-suite.log for debugging.
Some test(s) failed.  Please report this to bugs@moosefs.com,
together with the test-suite.log file (gzipped) and your system
information.  Thanks.
============================================================================
make[3]: *** [Makefile:1055: test-suite.log] Error 1
make[3]: Leaving directory &#x27;/nix/build/nix-7488-3868119194/source/mfstests&#x27;
make[2]: *** [Makefile:1190: check-TESTS] Error 2
make[2]: Leaving directory &#x27;/nix/build/nix-7488-3868119194/source/mfstests&#x27;
make[1]: *** [Makefile:1290: check-am] Error 2
make[1]: Leaving directory &#x27;/nix/build/nix-7488-3868119194/source/mfstests&#x27;
make: *** [Makefile:488: check-recursive] Error 1</pre>

qemu-python-utils
<pre>                        Number of times to reconnect before giving up.
  --retry-delay RETRY_DELAY
                        Time(s) to wait before next retry. Default action is
                        to wait 2s between each retry.
  --log-file LOG_FILE   The Log file name
  --log-level LOG_LEVEL
                        Log level &lt;CRITICAL|ERROR|WARNING|INFO|DEBUG|&gt;
  --asyncio-debug       Enable debug mode for asyncio loop. Generates lot of
                        output, makes TUI unusable when logs are logged in the
                        TUI. Use only when logging to a file.
Traceback (most recent call last):
  File &quot;/nix/store/2krmaa14frzljy580vcjpwi1zcsypaqg-python3.13-qemu-0.6.1.0a1/bin/.qom-wrapped&quot;, line 6, in &lt;module&gt;
    from qemu.utils.qom import main
  File &quot;/nix/store/2krmaa14frzljy580vcjpwi1zcsypaqg-python3.13-qemu-0.6.1.0a1/lib/python3.13/site-packages/qemu/utils/qom.py&quot;, line 40, in &lt;module&gt;
    from .qom_fuse import QOMFuse
  File &quot;/nix/store/2krmaa14frzljy580vcjpwi1zcsypaqg-python3.13-qemu-0.6.1.0a1/lib/python3.13/site-packages/qemu/utils/qom_fuse.py&quot;, line 48, in &lt;module&gt;
    import fuse
  File &quot;/nix/store/b24d6j5y781y548nppg4qzab99zc417j-python3.13-fusepy-3.0.1/lib/python3.13/site-packages/fuse.py&quot;, line 115, in &lt;module&gt;
    raise EnvironmentError(&#x27;Unable to find libfuse&#x27;)
OSError: Unable to find libfuse</pre>

resticprofile
<pre>testing.tRunner.func1.2({0x23bb0a0, 0x35cd25b829c0})
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:1974 +0x232
testing.tRunner.func1()
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:1977 +0x349
panic({0x23bb0a0?, 0x35cd25b829c0?})
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/runtime/panic.go:860 +0x13a
net/http/httptest.newLocalListener()
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/net/http/httptest/server.go:72 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x2509480, 0x35cd25b86aa0})
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/net/http/httptest/server.go:107 +0x25
github.com/creativeprojects/resticprofile/monitor/hook.TestSend.func1(0x35cd25bfa6c8)
	/nix/build/nix-7488-3868119225/source/monitor/hook/sender_test.go:79 +0xf5
testing.tRunner(0x35cd25bfa6c8, 0x35cd25b82960)
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:2036 +0xea
created by testing.(*T).Run in goroutine 33
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:2101 +0x4c5
FAIL	github.com/creativeprojects/resticprofile/monitor/hook	1.240s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- alist

  :x: 18 packages failed to build:

- acquire (python313Packages.acquire)
- acquire.dist (python313Packages.acquire.dist)
- celeste
- diffoscope
- diffoscope.dist
- diffoscope.man
- gtk-frdp
- moosefs
- python313Packages.dissect
- python313Packages.dissect-target
- python313Packages.dissect-target.dist
- python313Packages.dissect.dist
- qemu-python-utils
- qemu-python-utils.dist
- resticprofile
- sbclPackages.cl-fuse
- sbclPackages.cl-fuse-meta-fs
- sbclPackages.query-fs

  :white_check_mark: 104 packages built:

- _9pfs
- adbfs-rootless
- afflib
- afuse
- android-file-transfer
- apfs-fuse
- archivemount
- avfs
- backrest
- bindfs
- binwalk
- borgbackup
- borgbackup.dist
- borgbackup.doc
- borgbackup.man
- borgmatic
- borgmatic.dist
- boxfs
- btfs
- chickenPackages_5.chickenEggs.fuse
- copyparty
- copyparty-full-buggy
- copyparty-full-buggy.dist
- copyparty-min
- copyparty-min.dist
- copyparty-most
- copyparty-most.dist
- copyparty.dist
- cryfs
- cryptor
- curlftpfs
- darling-dmg
- dislocker
- dpt-rp1-py
- dpt-rp1-py.dist
- emborg (python313Packages.emborg)
- emborg.dist (python313Packages.emborg.dist)
- exfat
- exfat.man
- ext4fuse
- fuse (fuse2, macfuse-stubs)
- fuse-archive
- fuse-ext2
- fuse3
- ghidra-extensions.ghidraninja-ghidra-scripts
- git-annex-remote-rclone
- gocryptfs
- httpfs2
- ifuse
- jmtpfs
- libbde
- libtapi
- libtapi.bin
- libtapi.dev
- megacmd
- mp3fs
- mtkclient
- mtkclient.dist
- ntfs3g (ntfsprogs)
- ntfs3g.dev (ntfsprogs.dev)
- ntfs3g.doc (ntfsprogs.doc)
- ntfs3g.man (ntfsprogs.man)
- openlist
- pfsshell
- plakar
- prometheus-borgmatic-exporter
- prometheus-borgmatic-exporter.dist
- prometheus-restic-exporter
- python313Packages.fusepy
- python313Packages.fusepy.dist
- python313Packages.htmllistparse
- python313Packages.htmllistparse.dist
- python313Packages.llfuse
- python313Packages.llfuse.dist
- python313Packages.rclone-python
- python313Packages.rclone-python.dist
- python314Packages.emborg
- python314Packages.emborg.dist
- python314Packages.fusepy
- python314Packages.fusepy.dist
- python314Packages.htmllistparse
- python314Packages.htmllistparse.dist
- python314Packages.llfuse
- python314Packages.llfuse.dist
- python314Packages.rclone-python
- python314Packages.rclone-python.dist
- rclone
- rclone.man
- redu
- restic
- restique
- romdirfs
- s3backer
- s3fs
- sleuthkit
- sqlar
- squashfuse
- sshfs (sshfs-fuse)
- sshfs.man (sshfs-fuse.man)
- svnfs
- telepresence2
- wdfs
- wiimms-iso-tools
- wimlib

---

Error logs: `aarch64-darwin`

diffoscope
<pre>has_null_source = False, has_details = True

    def assert_non_existing(
        monkeypatch, fixture, has_null_source=True, has_details=True
    ):
        monkeypatch.setattr(Config(), &quot;new_file&quot;, True)
        assert Config().new_file, &quot;Did not get patched&quot;

        difference = fixture.compare(MissingFile(&quot;/nonexisting&quot;, fixture))

        assert difference.source2 == &quot;/nonexisting&quot;
&gt;       assert not has_details or len(difference.details) &gt; 0
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       AssertionError

tests/utils/nonexisting.py:34: AssertionError
=========================== short test summary info ============================
FAILED tests/comparators/test_hdf.py::test_diff - IndexError: list index out of range
FAILED tests/comparators/test_hdf.py::test_compare_non_existing - AssertionError
= 2 failed, 684 passed, 60 skipped, 15 deselected, 1 xpassed in 184.51s (0:03:04) =</pre>

gtk-frdp
<pre> 1691 |         g_warning (&quot;Content of a directory was requested!&quot;);
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../src/frdp-channel-clipboard.c:1618:41: note: initialize the variable &#x27;stream&#x27; to silence this warning
 1618 |   GFileInputStream               *stream;
      |                                         ^
      |                                          = NULL
../src/frdp-channel-clipboard.c:1736:47: warning: incompatible pointer types passing &#x27;struct fuse_entry_param *&#x27; to parameter of type &#x27;const struct fuse_darwin_entry_param *&#x27; [-Wincompatible-pointer-types]
 1736 |           fuse_reply_entry (request-&gt;request, &amp;entry);
      |                                               ^~~~~~
/nix/store/lvrjqjrfy0qz357jc9ahpgdch9gm0p6d-macfuse-stubs-5.1.3/include/fuse3/fuse_lowlevel.h:1495:2: note: passing argument to parameter here
 1495 |         fuse_reply_entry,
      |         ^
../src/frdp-channel-clipboard.c:1744:46: warning: incompatible pointer types passing &#x27;struct stat *&#x27; to parameter of type &#x27;const struct fuse_darwin_attr *&#x27; [-Wincompatible-pointer-types]
 1744 |           fuse_reply_attr (request-&gt;request, &amp;attr, 1);
      |                                              ^~~~~
/nix/store/lvrjqjrfy0qz357jc9ahpgdch9gm0p6d-macfuse-stubs-5.1.3/include/fuse3/fuse_lowlevel.h:1538:2: note: passing argument to parameter here
 1538 |         fuse_reply_attr,
      |         ^
11 warnings generated.
ninja: build stopped: subcommand failed.</pre>

moosefs
<pre># TOTAL: 5
# PASS:  3
# SKIP:  0
# XFAIL: 0
# FAIL:  2
# XPASS: 0
# ERROR: 0
============================================================================
See mfstests/test-suite.log for debugging.
Some test(s) failed.  Please report this to bugs@moosefs.com,
together with the test-suite.log file (gzipped) and your system
information.  Thanks.
============================================================================
make[3]: *** [Makefile:1055: test-suite.log] Error 1
make[3]: Leaving directory &#x27;/nix/build/nix-60042-2023578554/source/mfstests&#x27;
make[2]: *** [Makefile:1190: check-TESTS] Error 2
make[2]: Leaving directory &#x27;/nix/build/nix-60042-2023578554/source/mfstests&#x27;
make[1]: *** [Makefile:1290: check-am] Error 2
make[1]: Leaving directory &#x27;/nix/build/nix-60042-2023578554/source/mfstests&#x27;
make: *** [Makefile:488: check-recursive] Error 1</pre>

qemu-python-utils
<pre>                        Number of times to reconnect before giving up.
  --retry-delay RETRY_DELAY
                        Time(s) to wait before next retry. Default action is
                        to wait 2s between each retry.
  --log-file LOG_FILE   The Log file name
  --log-level LOG_LEVEL
                        Log level &lt;CRITICAL|ERROR|WARNING|INFO|DEBUG|&gt;
  --asyncio-debug       Enable debug mode for asyncio loop. Generates lot of
                        output, makes TUI unusable when logs are logged in the
                        TUI. Use only when logging to a file.
Traceback (most recent call last):
  File &quot;/nix/store/aniqqff9b3zwdvissl09vkskj8v3zb9d-python3.13-qemu-0.6.1.0a1/bin/.qom-wrapped&quot;, line 6, in &lt;module&gt;
    from qemu.utils.qom import main
  File &quot;/nix/store/aniqqff9b3zwdvissl09vkskj8v3zb9d-python3.13-qemu-0.6.1.0a1/lib/python3.13/site-packages/qemu/utils/qom.py&quot;, line 40, in &lt;module&gt;
    from .qom_fuse import QOMFuse
  File &quot;/nix/store/aniqqff9b3zwdvissl09vkskj8v3zb9d-python3.13-qemu-0.6.1.0a1/lib/python3.13/site-packages/qemu/utils/qom_fuse.py&quot;, line 48, in &lt;module&gt;
    import fuse
  File &quot;/nix/store/i8m3453g1gmb64jkjvrb0ibn1qxsxa9g-python3.13-fusepy-3.0.1/lib/python3.13/site-packages/fuse.py&quot;, line 115, in &lt;module&gt;
    raise EnvironmentError(&#x27;Unable to find libfuse&#x27;)
OSError: Unable to find libfuse</pre>

resticprofile
<pre>testing.tRunner.func1.2({0x1016def40, 0x27f29ec15df0})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:1974 +0x1a0
testing.tRunner.func1()
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:1977 +0x318
panic({0x1016def40?, 0x27f29ec15df0?})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/runtime/panic.go:860 +0x12c
net/http/httptest.newLocalListener()
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x10182cfe0, 0x27f29ef4e480})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:107 +0x28
github.com/creativeprojects/resticprofile/monitor/hook.TestSend.func1(0x27f29ec79688)
	/nix/build/nix-60042-2023578596/source/monitor/hook/sender_test.go:79 +0xb8
testing.tRunner(0x27f29ec79688, 0x27f29ec15d90)
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 19
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	github.com/creativeprojects/resticprofile/monitor/hook	0.030s
FAIL</pre>
