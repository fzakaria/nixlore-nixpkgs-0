From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: fix build on Darwin with newer clang
Date: Sun, 17 May 2026 16:00:37 +0000
Message-ID: <508837.c4471300321@nixpkgs.nixlore.dev>
In-Reply-To: <508837@nixpkgs.nixlore.dev>
References: <508837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508837#issuecomment-4471300321
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 508837 --additional-package samba.passthru.tests.cross --additional-package samba.passthru.tests.version --additional-package samba.passthru.tests.pkg-config`
Commit: `65c38847368519e9152178b5e6da3f3f64624232`

---
### `x86_64-darwin`

  :fast_forward: 3 packages marked as broken and skipped:

- samba.passthru.tests.cross
- samba.passthru.tests.cross.dev
- samba.passthru.tests.cross.man

  :x: 9 packages failed to build:

- python313Packages.pysmbc
- python313Packages.pysmbc.dist
- python314Packages.pysmbc
- python314Packages.pysmbc.dist
- samba.passthru.tests.version
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)
- termscp

  :white_check_mark: 15 packages built:

- enum4linux
- enum4linux-ng
- enum4linux-ng.dist
- legba
- php82Extensions.smbclient
- php83Extensions.smbclient
- phpExtensions.smbclient (php84Extensions.smbclient)
- php85Extensions.smbclient
- qemu_full
- qemu_full.doc
- samba (samba4)
- samba.dev (samba4.dev)
- samba.man (samba4.man)
- samba.passthru.tests.pkg-config
- thc-hydra

---
### `aarch64-darwin`

  :fast_forward: 3 packages marked as broken and skipped:

- samba.passthru.tests.cross
- samba.passthru.tests.cross.dev
- samba.passthru.tests.cross.man

  :x: 9 packages failed to build:

- python313Packages.pysmbc
- python313Packages.pysmbc.dist
- python314Packages.pysmbc
- python314Packages.pysmbc.dist
- samba.passthru.tests.version
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)
- termscp

  :white_check_mark: 15 packages built:

- enum4linux
- enum4linux-ng
- enum4linux-ng.dist
- legba
- php82Extensions.smbclient
- php83Extensions.smbclient
- phpExtensions.smbclient (php84Extensions.smbclient)
- php85Extensions.smbclient
- qemu_full
- qemu_full.doc
- samba (samba4)
- samba.dev (samba4.dev)
- samba.man (samba4.man)
- samba.passthru.tests.pkg-config
- thc-hydra

---

Error logs: `x86_64-darwin`

python313Packages.pysmbc
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/mgd8qy2z9xj5y7lkrfw1zw2l6adanc1d-python3-3.13.12/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/2ixn10ij9bdwld6r1bi33nd96kggma6h-python3.13-pysmbc-1.0.25.1/lib/python3.13/site-packages/smbc/__init__.py&quot;, line 2, in &lt;module&gt;
    from _smbc import *
ImportError: dlopen(/nix/store/2ixn10ij9bdwld6r1bi33nd96kggma6h-python3.13-pysmbc-1.0.25.1/lib/python3.13/site-packages/_smbc.cpython-313-darwin.so, 0x0002): Library not loaded: /nix/var/nix/builds/nix-10823-3312345906/samba-4.23.5/bin/default/lib/replace/libreplace-private-samba.dylib
  Referenced from: &lt;90627DB0-065F-399E-846E-780B57A25D75&gt; /nix/store/hzpv050zrybvwz1lksxicp6vvljd6ij4-samba-4.23.5/lib/libsmbclient.0.8.1.dylib
  Reason: tried: &#x27;/nix/var/nix/builds/nix-10823-3312345906/samba-4.23.5/bin/default/lib/replace/libreplace-private-samba.dylib&#x27; (no such file)</pre>

python314Packages.pysmbc
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/9fbffrjs4wd3cy9ami06bdzvdh2fzkgk-python3-3.14.3/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1398, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/41rlhz3g0gjzyz85y583dcjs77br56n8-python3.14-pysmbc-1.0.25.1/lib/python3.14/site-packages/smbc/__init__.py&quot;, line 2, in &lt;module&gt;
    from _smbc import *
ImportError: dlopen(/nix/store/41rlhz3g0gjzyz85y583dcjs77br56n8-python3.14-pysmbc-1.0.25.1/lib/python3.14/site-packages/_smbc.cpython-314-darwin.so, 0x0002): Library not loaded: /nix/var/nix/builds/nix-10823-3312345906/samba-4.23.5/bin/default/lib/replace/libreplace-private-samba.dylib
  Referenced from: &lt;90627DB0-065F-399E-846E-780B57A25D75&gt; /nix/store/hzpv050zrybvwz1lksxicp6vvljd6ij4-samba-4.23.5/lib/libsmbclient.0.8.1.dylib
  Reason: tried: &#x27;/nix/var/nix/builds/nix-10823-3312345906/samba-4.23.5/bin/default/lib/replace/libreplace-private-samba.dylib&#x27; (no such file)</pre>

samba.passthru.tests.version
<pre>/nix/store/hzpv050zrybvwz1lksxicp6vvljd6ij4-samba-4.23.5/bin/smbd -V returned a non-zero exit code.
dyld[79908]: Library not loaded: /nix/var/nix/builds/nix-10823-3312345906/samba-4.23.5/bin/default/source3/libsecrets3-private-samba.dylib
  Referenced from: &lt;2CCC3E03-7E9F-3B62-837B-242546523B9C&gt; {{storeDir}}/bin/smbd
  Reason: tried: &#x27;/nix/var/nix/builds/nix-10823-3312345906/samba-4.23.5/bin/default/source3/libsecrets3-private-samba.dylib&#x27; (no such file)</pre>

sambaFull
<pre>[2204/4167] Compiling bin/default/python/samba_python.cpython-313-darwin.empty.c
../../source4/kdc/db-glue.c:1399:21: error: call to undeclared function &#x27;reallocarray&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 1399 |                                 pub_keys.keys = reallocarray(pub_keys.keys,
      |                                                 ^
../../source4/kdc/db-glue.c:1399:21: note: did you mean &#x27;realloc_array&#x27;?
../../source4/../lib/util/samba_util.h:503:16: note: &#x27;realloc_array&#x27; declared here
  503 | _PUBLIC_ void *realloc_array(void *ptr, size_t el_size, unsigned count, bool free_on_fail);
      |                ^
../../source4/kdc/db-glue.c:1399:19: error: incompatible integer to pointer conversion assigning to &#x27;struct sdb_pub_key *&#x27; from &#x27;int&#x27; [-Wint-conversion]
 1399 |                                 pub_keys.keys = reallocarray(pub_keys.keys,
      |                                               ^ ~~~~~~~~~~~~~~~~~~~~~~~~~~~
 1400 |                                                         pub_keys.len + 1,
      |                                                         ~~~~~~~~~~~~~~~~~
 1401 |                                                         sizeof(pub_key));
      |                                                         ~~~~~~~~~~~~~~~~
2 errors generated.

Waf: Leaving directory `/nix/var/nix/builds/nix-10823-3312345904/samba-4.23.5/bin/default&#x27;
Build failed
 -&gt; task in &#x27;db-glue.objlist&#x27; failed with exit status 1 (run with -v to display more information)</pre>

termscp
<pre>warning: termscp@1.0.0: could not find repository at &#x27;/nix/var/nix/builds/nix-10823-3312393550/source&#x27;; class=Repository (6); code=NotFound (-3)
warning: termscp@1.0.0: VERGEN_GIT_BRANCH set to default
warning: termscp@1.0.0: VERGEN_GIT_COMMIT_AUTHOR_EMAIL set to default
warning: termscp@1.0.0: VERGEN_GIT_COMMIT_AUTHOR_NAME set to default
warning: termscp@1.0.0: VERGEN_GIT_COMMIT_COUNT set to default
warning: termscp@1.0.0: VERGEN_GIT_COMMIT_DATE set to default
warning: termscp@1.0.0: VERGEN_GIT_COMMIT_MESSAGE set to default
warning: termscp@1.0.0: VERGEN_GIT_COMMIT_TIMESTAMP set to default
warning: termscp@1.0.0: VERGEN_GIT_DESCRIBE set to default
warning: termscp@1.0.0: VERGEN_GIT_SHA set to default
warning: termscp@1.0.0: VERGEN_GIT_DIRTY set to default
    Finished `release` profile [optimized] target(s) in 27.71s
     Running unittests src/main.rs (target/x86_64-apple-darwin/release/deps/termscp-7f40c5cc891ae40c)
dyld[17455]: Library not loaded: /nix/var/nix/builds/nix-10823-3312345906/samba-4.23.5/bin/default/lib/replace/libreplace-private-samba.dylib
  Referenced from: &lt;90627DB0-065F-399E-846E-780B57A25D75&gt; /nix/store/hzpv050zrybvwz1lksxicp6vvljd6ij4-samba-4.23.5/lib/libsmbclient.0.8.1.dylib
  Reason: tried: &#x27;/nix/var/nix/builds/nix-10823-3312345906/samba-4.23.5/bin/default/lib/replace/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/nix/var/nix/builds/nix-10823-3312393550/source/target/x86_64-apple-darwin/release/build/aws-lc-sys-7228df9463331eed/out/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/nix/var/nix/builds/nix-10823-3312393550/source/target/x86_64-apple-darwin/release/build/mac-notification-sys-bca26dcb96cca873/out/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/nix/var/nix/builds/nix-10823-3312393550/source/target/x86_64-apple-darwin/release/build/ring-bbd4387a607f93dc/out/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/nix/var/nix/builds/nix-10823-3312393550/source/target/x86_64-apple-darwin/release/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/nix/var/nix/builds/nix-10823-3312393550/source/target/x86_64-apple-darwin/release/deps/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/nix/store/93qg7k12insfi0dkq3949g7b5sgr1sw2-rustc-1.94.1/lib/rustlib/x86_64-apple-darwin/lib/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/homeless-shelter/lib/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/usr/local/lib/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/usr/lib/libreplace-private-samba.dylib&#x27; (no such file, not in dyld cache)
error: test failed, to rerun pass `--bin termscp`

Caused by:
  process didn&#x27;t exit successfully: `/nix/var/nix/builds/nix-10823-3312393550/source/target/x86_64-apple-darwin/release/deps/termscp-7f40c5cc891ae40c &#x27;--skip=cli::remote::test::test_should_make_remote_args_from_one_bookmark_and_one_remote_with_local_dir&#x27; &#x27;--skip=cli::remote::test::test_should_make_remote_args_from_two_bookmarks_and_local_dir&#x27; &#x27;--skip=cli::remote::test::test_should_make_remote_args_from_two_remotes_and_local_dir&#x27; &#x27;--skip=system::auto_update::test::test_should_check_whether_github_api_is_reachable&#x27; &#x27;--skip=system::environment::tests::test_system_environment_get_config_dir_err&#x27; &#x27;--skip=system::watcher::test::should_poll_file_removed&#x27; &#x27;--skip=system::watcher::test::should_poll_file_update&#x27; &#x27;--skip=system::watcher::test::should_poll_nothing&#x27;` (signal: 6, SIGABRT: process abort signal)</pre>

---

Error logs: `aarch64-darwin`

python313Packages.pysmbc
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/4h3svqgclnlgj0qzqb5qavvvf5k24w7x-python3.13-pysmbc-1.0.25.1/lib/python3.13/site-packages/smbc/__init__.py&quot;, line 2, in &lt;module&gt;
    from _smbc import *
ImportError: dlopen(/nix/store/4h3svqgclnlgj0qzqb5qavvvf5k24w7x-python3.13-pysmbc-1.0.25.1/lib/python3.13/site-packages/_smbc.cpython-313-darwin.so, 0x0002): Library not loaded: /nix/var/nix/builds/nix-10823-3312262447/samba-4.23.5/bin/default/lib/replace/libreplace-private-samba.dylib
  Referenced from: &lt;4265CF11-4666-3C19-907B-C06F61CC43E7&gt; /nix/store/vch400rmbnxkspxwhj2c9h0w80b1d61b-samba-4.23.5/lib/libsmbclient.0.8.1.dylib
  Reason: tried: &#x27;/nix/var/nix/builds/nix-10823-3312262447/samba-4.23.5/bin/default/lib/replace/libreplace-private-samba.dylib&#x27; (no such file)</pre>

python314Packages.pysmbc
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/4bnf42zl2pw977ryf95g851iz7spd9zc-python3-3.14.3/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1398, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/q41k7klb5jg3hjc7zwi69pwal80hhc0a-python3.14-pysmbc-1.0.25.1/lib/python3.14/site-packages/smbc/__init__.py&quot;, line 2, in &lt;module&gt;
    from _smbc import *
ImportError: dlopen(/nix/store/q41k7klb5jg3hjc7zwi69pwal80hhc0a-python3.14-pysmbc-1.0.25.1/lib/python3.14/site-packages/_smbc.cpython-314-darwin.so, 0x0002): Library not loaded: /nix/var/nix/builds/nix-10823-3312262447/samba-4.23.5/bin/default/lib/replace/libreplace-private-samba.dylib
  Referenced from: &lt;4265CF11-4666-3C19-907B-C06F61CC43E7&gt; /nix/store/vch400rmbnxkspxwhj2c9h0w80b1d61b-samba-4.23.5/lib/libsmbclient.0.8.1.dylib
  Reason: tried: &#x27;/nix/var/nix/builds/nix-10823-3312262447/samba-4.23.5/bin/default/lib/replace/libreplace-private-samba.dylib&#x27; (no such file)</pre>

samba.passthru.tests.version
<pre>/nix/store/vch400rmbnxkspxwhj2c9h0w80b1d61b-samba-4.23.5/bin/smbd -V returned a non-zero exit code.
dyld[64049]: Library not loaded: /nix/var/nix/builds/nix-10823-3312262447/samba-4.23.5/bin/default/source3/libsecrets3-private-samba.dylib
  Referenced from: &lt;9735094E-8162-39D5-875E-738A2306E0CA&gt; {{storeDir}}/bin/smbd
  Reason: tried: &#x27;/nix/var/nix/builds/nix-10823-3312262447/samba-4.23.5/bin/default/source3/libsecrets3-private-samba.dylib&#x27; (no such file)</pre>

sambaFull
<pre>[2204/4167] Compiling bin/default/python/samba_python.cpython-313-darwin.empty.c
../../source4/kdc/db-glue.c:1399:21: error: call to undeclared function &#x27;reallocarray&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 1399 |                                 pub_keys.keys = reallocarray(pub_keys.keys,
      |                                                 ^
../../source4/kdc/db-glue.c:1399:21: note: did you mean &#x27;realloc_array&#x27;?
../../source4/../lib/util/samba_util.h:503:16: note: &#x27;realloc_array&#x27; declared here
  503 | _PUBLIC_ void *realloc_array(void *ptr, size_t el_size, unsigned count, bool free_on_fail);
      |                ^
../../source4/kdc/db-glue.c:1399:19: error: incompatible integer to pointer conversion assigning to &#x27;struct sdb_pub_key *&#x27; from &#x27;int&#x27; [-Wint-conversion]
 1399 |                                 pub_keys.keys = reallocarray(pub_keys.keys,
      |                                               ^ ~~~~~~~~~~~~~~~~~~~~~~~~~~~
 1400 |                                                         pub_keys.len + 1,
      |                                                         ~~~~~~~~~~~~~~~~~
 1401 |                                                         sizeof(pub_key));
      |                                                         ~~~~~~~~~~~~~~~~
2 errors generated.

Waf: Leaving directory `/nix/var/nix/builds/nix-10823-3312345867/samba-4.23.5/bin/default&#x27;
Build failed
 -&gt; task in &#x27;db-glue.objlist&#x27; failed with exit status 1 (run with -v to display more information)</pre>

termscp
<pre>warning: termscp@1.0.0: could not find repository at &#x27;/nix/var/nix/builds/nix-10823-3312393551/source&#x27;; class=Repository (6); code=NotFound (-3)
warning: termscp@1.0.0: VERGEN_GIT_BRANCH set to default
warning: termscp@1.0.0: VERGEN_GIT_COMMIT_AUTHOR_EMAIL set to default
warning: termscp@1.0.0: VERGEN_GIT_COMMIT_AUTHOR_NAME set to default
warning: termscp@1.0.0: VERGEN_GIT_COMMIT_COUNT set to default
warning: termscp@1.0.0: VERGEN_GIT_COMMIT_DATE set to default
warning: termscp@1.0.0: VERGEN_GIT_COMMIT_MESSAGE set to default
warning: termscp@1.0.0: VERGEN_GIT_COMMIT_TIMESTAMP set to default
warning: termscp@1.0.0: VERGEN_GIT_DESCRIBE set to default
warning: termscp@1.0.0: VERGEN_GIT_SHA set to default
warning: termscp@1.0.0: VERGEN_GIT_DIRTY set to default
    Finished `release` profile [optimized] target(s) in 18.88s
     Running unittests src/main.rs (target/aarch64-apple-darwin/release/deps/termscp-55b43e78efc95001)
dyld[35212]: Library not loaded: /nix/var/nix/builds/nix-10823-3312262447/samba-4.23.5/bin/default/lib/replace/libreplace-private-samba.dylib
  Referenced from: &lt;4265CF11-4666-3C19-907B-C06F61CC43E7&gt; /nix/store/vch400rmbnxkspxwhj2c9h0w80b1d61b-samba-4.23.5/lib/libsmbclient.0.8.1.dylib
  Reason: tried: &#x27;/nix/var/nix/builds/nix-10823-3312262447/samba-4.23.5/bin/default/lib/replace/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/nix/var/nix/builds/nix-10823-3312393551/source/target/aarch64-apple-darwin/release/build/aws-lc-sys-3f4d03e90714ce38/out/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/nix/var/nix/builds/nix-10823-3312393551/source/target/aarch64-apple-darwin/release/build/mac-notification-sys-f84261e7440ca6b4/out/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/nix/var/nix/builds/nix-10823-3312393551/source/target/aarch64-apple-darwin/release/build/ring-81a8f259dcfb20c8/out/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/nix/var/nix/builds/nix-10823-3312393551/source/target/aarch64-apple-darwin/release/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/nix/var/nix/builds/nix-10823-3312393551/source/target/aarch64-apple-darwin/release/deps/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/nix/store/ykvn85qxw9m80qgd2w003v8zhk0s3cq0-rustc-1.94.1/lib/rustlib/aarch64-apple-darwin/lib/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/homeless-shelter/lib/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/usr/local/lib/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/usr/lib/libreplace-private-samba.dylib&#x27; (no such file, not in dyld cache)
error: test failed, to rerun pass `--bin termscp`

Caused by:
  process didn&#x27;t exit successfully: `/nix/var/nix/builds/nix-10823-3312393551/source/target/aarch64-apple-darwin/release/deps/termscp-55b43e78efc95001 &#x27;--skip=cli::remote::test::test_should_make_remote_args_from_one_bookmark_and_one_remote_with_local_dir&#x27; &#x27;--skip=cli::remote::test::test_should_make_remote_args_from_two_bookmarks_and_local_dir&#x27; &#x27;--skip=cli::remote::test::test_should_make_remote_args_from_two_remotes_and_local_dir&#x27; &#x27;--skip=system::auto_update::test::test_should_check_whether_github_api_is_reachable&#x27; &#x27;--skip=system::environment::tests::test_system_environment_get_config_dir_err&#x27; &#x27;--skip=system::watcher::test::should_poll_file_removed&#x27; &#x27;--skip=system::watcher::test::should_poll_file_update&#x27; &#x27;--skip=system::watcher::test::should_poll_nothing&#x27;` (signal: 6, SIGABRT: process abort signal)</pre>
