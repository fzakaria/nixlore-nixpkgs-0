From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xdoctest: 1.3.0 -> 1.3.2
Date: Thu, 23 Apr 2026 02:29:04 +0000
Message-ID: <505732.c4301344937@nixpkgs.nixlore.dev>
In-Reply-To: <505732@nixpkgs.nixlore.dev>
References: <505732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505732#issuecomment-4301344937
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 505732`
Commit: `f2473422c1da1fd10f334a201082753b43ed35a8`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.line-profiler
- python313Packages.line-profiler.dist
- python314Packages.line-profiler
- python314Packages.line-profiler.dist

  :white_check_mark: 10 packages built:

- gaphor
- gaphor.dist
- python313Packages.ubelt
- python313Packages.ubelt.dist
- python313Packages.xdoctest
- python313Packages.xdoctest.dist
- python314Packages.ubelt
- python314Packages.ubelt.dist
- python314Packages.xdoctest
- python314Packages.xdoctest.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.line-profiler
- python313Packages.line-profiler.dist
- python314Packages.line-profiler
- python314Packages.line-profiler.dist

  :white_check_mark: 10 packages built:

- gaphor
- gaphor.dist
- python313Packages.ubelt
- python313Packages.ubelt.dist
- python313Packages.xdoctest
- python313Packages.xdoctest.dist
- python314Packages.ubelt
- python314Packages.ubelt.dist
- python314Packages.xdoctest
- python314Packages.xdoctest.dist

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- python313Packages.line-profiler
- python313Packages.line-profiler.dist
- python314Packages.line-profiler
- python314Packages.line-profiler.dist

  :white_check_mark: 8 packages built:

- python313Packages.ubelt
- python313Packages.ubelt.dist
- python313Packages.xdoctest
- python313Packages.xdoctest.dist
- python314Packages.ubelt
- python314Packages.ubelt.dist
- python314Packages.xdoctest
- python314Packages.xdoctest.dist

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python313Packages.line-profiler
- python313Packages.line-profiler.dist
- python314Packages.line-profiler
- python314Packages.line-profiler.dist

  :white_check_mark: 8 packages built:

- python313Packages.ubelt
- python313Packages.ubelt.dist
- python313Packages.xdoctest
- python313Packages.xdoctest.dist
- python314Packages.ubelt
- python314Packages.ubelt.dist
- python314Packages.xdoctest
- python314Packages.xdoctest.dist

---

Error logs: `x86_64-linux`

python313Packages.line-profiler
<pre>                dir_out.mkdir(exist_ok=True)
                file_in = dir_in / fname
                file_out = dir_out / replace(fname)
                file_out.write_text(replace(file_in.read_text()))
        # There should only be one Cython source file
&gt;       cython_source, = tmp_path.glob(&#x27;*.pyx&#x27;)
        ^^^^^^^^^^^^^^
E       ValueError: not enough values to unpack (expected 1, got 0)

tests/test_cython.py:57: ValueError
=============================== warnings summary ===============================
tests/test_ipython.py::TestIPython::test_init
  /nix/store/7nahkvjpz7zmc3hffbnyv5n83xvbm4kq-python3.13-ipython-9.9.0/lib/python3.13/site-packages/IPython/paths.py:66: UserWarning: IPython parent &#x27;/homeless-shelter&#x27; is not a writable location, using a temp directory.
    warn(&quot;IPython parent &#x27;{0}&#x27; is not a writable location,&quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_cython.py::test_recover_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
ERROR tests/test_cython.py::test_profile_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
============= 224 passed, 1 skipped, 1 warning, 2 errors in 12.13s =============</pre>

python314Packages.line-profiler
<pre>    warn(&quot;IPython parent &#x27;{0}&#x27; is not a writable location,&quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_complex_case.py::test_varied_complex_invocations - assert 21 &gt; 100
FAILED tests/test_sys_monitoring.py::test_wrapping_trace[True] - assert None is &lt;test_sys_monitoring.LineCallback object at 0x7ffff2b14410&gt;
FAILED tests/test_sys_monitoring.py::test_wrapping_trace[False] - assert None is &lt;test_sys_monitoring.LineCallback object at 0x7ffff2b156d0&gt;
FAILED tests/test_sys_monitoring.py::test_callback_switching[False] - assert None in (&lt;test_sys_monitoring._test_callback_switching_helper.&lt;local...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-True-True-True] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-True-True-False] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-True-False-True] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-True-False-False] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-False-True-True] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-False-True-False] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-False-False-True] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-False-False-False] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_toggle_local_events[False] - assert None is &lt;test_sys_monitoring._test_callback_toggle_local_events_help...
ERROR tests/test_cython.py::test_recover_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
ERROR tests/test_cython.py::test_profile_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
======= 13 failed, 211 passed, 1 skipped, 1 warning, 2 errors in 12.32s ========</pre>

---

Error logs: `aarch64-linux`

python313Packages.line-profiler
<pre>                dir_out.mkdir(exist_ok=True)
                file_in = dir_in / fname
                file_out = dir_out / replace(fname)
                file_out.write_text(replace(file_in.read_text()))
        # There should only be one Cython source file
&gt;       cython_source, = tmp_path.glob(&#x27;*.pyx&#x27;)
        ^^^^^^^^^^^^^^
E       ValueError: not enough values to unpack (expected 1, got 0)

tests/test_cython.py:57: ValueError
=============================== warnings summary ===============================
tests/test_ipython.py::TestIPython::test_init
  /nix/store/d04n0ivf6xfgcwjy2z6mbbn591y9wkfp-python3.13-ipython-9.9.0/lib/python3.13/site-packages/IPython/paths.py:66: UserWarning: IPython parent &#x27;/homeless-shelter&#x27; is not a writable location, using a temp directory.
    warn(&quot;IPython parent &#x27;{0}&#x27; is not a writable location,&quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_cython.py::test_recover_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
ERROR tests/test_cython.py::test_profile_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
======= 224 passed, 1 skipped, 1 warning, 2 errors in 324.12s (0:05:24) ========</pre>

python314Packages.line-profiler
<pre>    warn(&quot;IPython parent &#x27;{0}&#x27; is not a writable location,&quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_complex_case.py::test_varied_complex_invocations - assert 21 &gt; 100
FAILED tests/test_sys_monitoring.py::test_wrapping_trace[True] - assert None is &lt;test_sys_monitoring.LineCallback object at 0xfffff2484410&gt;
FAILED tests/test_sys_monitoring.py::test_wrapping_trace[False] - assert None is &lt;test_sys_monitoring.LineCallback object at 0xfffff24856d0&gt;
FAILED tests/test_sys_monitoring.py::test_callback_switching[False] - assert None in (&lt;test_sys_monitoring._test_callback_switching_helper.&lt;local...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-True-True-True] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-True-True-False] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-True-False-True] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-True-False-False] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-False-True-True] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-False-True-False] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-False-False-True] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-False-False-False] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_toggle_local_events[False] - assert None is &lt;test_sys_monitoring._test_callback_toggle_local_events_help...
ERROR tests/test_cython.py::test_recover_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
ERROR tests/test_cython.py::test_profile_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
======= 13 failed, 211 passed, 1 skipped, 1 warning, 2 errors in 32.91s ========</pre>

---

Error logs: `x86_64-darwin`

python313Packages.line-profiler
<pre>                dir_out.mkdir(exist_ok=True)
                file_in = dir_in / fname
                file_out = dir_out / replace(fname)
                file_out.write_text(replace(file_in.read_text()))
        # There should only be one Cython source file
&gt;       cython_source, = tmp_path.glob(&#x27;*.pyx&#x27;)
        ^^^^^^^^^^^^^^
E       ValueError: not enough values to unpack (expected 1, got 0)

tests/test_cython.py:57: ValueError
=============================== warnings summary ===============================
tests/test_ipython.py::TestIPython::test_init
  /nix/store/cznbgg6mcks6n3vdrww8zkcqkwmpb344-python3.13-ipython-9.9.0/lib/python3.13/site-packages/IPython/paths.py:66: UserWarning: IPython parent &#x27;/homeless-shelter&#x27; is not a writable location, using a temp directory.
    warn(&quot;IPython parent &#x27;{0}&#x27; is not a writable location,&quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_cython.py::test_recover_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
ERROR tests/test_cython.py::test_profile_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
============= 224 passed, 1 skipped, 1 warning, 2 errors in 49.59s =============</pre>

python314Packages.line-profiler
<pre>  /nix/store/j8c3lvvf9q1c0vr24kxlv0zda667pqnq-python3.14-ipython-9.9.0/lib/python3.14/site-packages/IPython/paths.py:66: UserWarning: IPython parent &#x27;/homeless-shelter&#x27; is not a writable location, using a temp directory.
    warn(&quot;IPython parent &#x27;{0}&#x27; is not a writable location,&quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_sys_monitoring.py::test_wrapping_trace[True] - assert None is &lt;test_sys_monitoring.LineCallback object at 0x111b80410&gt;
FAILED tests/test_sys_monitoring.py::test_wrapping_trace[False] - assert None is &lt;test_sys_monitoring.LineCallback object at 0x111b81450&gt;
FAILED tests/test_sys_monitoring.py::test_callback_switching[False] - assert None in (&lt;test_sys_monitoring._test_callback_switching_helper.&lt;local...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-True-True-True] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-True-True-False] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-True-False-True] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-True-False-False] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-False-True-True] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-False-True-False] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-False-False-True] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-False-False-False] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_toggle_local_events[False] - assert None is &lt;test_sys_monitoring._test_callback_toggle_local_events_help...
ERROR tests/test_cython.py::test_recover_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
ERROR tests/test_cython.py::test_profile_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
======= 12 failed, 212 passed, 1 skipped, 1 warning, 2 errors in 50.40s ========</pre>

---

Error logs: `aarch64-darwin`

python313Packages.line-profiler
<pre>                dir_out.mkdir(exist_ok=True)
                file_in = dir_in / fname
                file_out = dir_out / replace(fname)
                file_out.write_text(replace(file_in.read_text()))
        # There should only be one Cython source file
&gt;       cython_source, = tmp_path.glob(&#x27;*.pyx&#x27;)
        ^^^^^^^^^^^^^^
E       ValueError: not enough values to unpack (expected 1, got 0)

tests/test_cython.py:57: ValueError
=============================== warnings summary ===============================
tests/test_ipython.py::TestIPython::test_init
  /nix/store/g1lsqkdh1rsjbxq80bsjh6170yvci9bn-python3.13-ipython-9.9.0/lib/python3.13/site-packages/IPython/paths.py:66: UserWarning: IPython parent &#x27;/homeless-shelter&#x27; is not a writable location, using a temp directory.
    warn(&quot;IPython parent &#x27;{0}&#x27; is not a writable location,&quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_cython.py::test_recover_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
ERROR tests/test_cython.py::test_profile_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
============= 224 passed, 1 skipped, 1 warning, 2 errors in 31.79s =============</pre>

python314Packages.line-profiler
<pre>  /nix/store/d3wp26bv7jvxyywri5vrhs9j22s5ygxl-python3.14-ipython-9.9.0/lib/python3.14/site-packages/IPython/paths.py:66: UserWarning: IPython parent &#x27;/homeless-shelter&#x27; is not a writable location, using a temp directory.
    warn(&quot;IPython parent &#x27;{0}&#x27; is not a writable location,&quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_sys_monitoring.py::test_wrapping_trace[True] - assert None is &lt;test_sys_monitoring.LineCallback object at 0x1053c4410&gt;
FAILED tests/test_sys_monitoring.py::test_wrapping_trace[False] - assert None is &lt;test_sys_monitoring.LineCallback object at 0x1053c5450&gt;
FAILED tests/test_sys_monitoring.py::test_callback_switching[False] - assert None in (&lt;test_sys_monitoring._test_callback_switching_helper.&lt;local...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-True-True-True] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-True-True-False] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-True-False-True] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-True-False-False] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-False-True-True] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-False-True-False] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-False-False-True] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_update_events[False-False-False-False] - assert None is &lt;test_sys_monitoring.test_callback_update_events.&lt;locals&gt;.Ev...
FAILED tests/test_sys_monitoring.py::test_callback_toggle_local_events[False] - assert None is &lt;test_sys_monitoring._test_callback_toggle_local_events_help...
ERROR tests/test_cython.py::test_recover_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
ERROR tests/test_cython.py::test_profile_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
======= 12 failed, 212 passed, 1 skipped, 1 warning, 2 errors in 28.97s ========</pre>
