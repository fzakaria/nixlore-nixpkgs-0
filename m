From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ubelt: 1.4.0 -> 1.4.1
Date: Mon, 16 Feb 2026 08:42:09 +0000
Message-ID: <489323.c3907148060@nixpkgs.nixlore.dev>
In-Reply-To: <489323@nixpkgs.nixlore.dev>
References: <489323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489323#issuecomment-3907148060
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 489323`
Commit: `9662a5007289c8d73d0d7a93344373b43c223616`

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.line-profiler
- python313Packages.line-profiler.dist
- python314Packages.line-profiler
- python314Packages.line-profiler.dist

  :white_check_mark: 4 packages built:

- python313Packages.ubelt
- python313Packages.ubelt.dist
- python314Packages.ubelt
- python314Packages.ubelt.dist

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- python313Packages.line-profiler
- python313Packages.line-profiler.dist
- python314Packages.line-profiler
- python314Packages.line-profiler.dist

  :white_check_mark: 4 packages built:

- python313Packages.ubelt
- python313Packages.ubelt.dist
- python314Packages.ubelt
- python314Packages.ubelt.dist

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python313Packages.line-profiler
- python313Packages.line-profiler.dist
- python314Packages.line-profiler
- python314Packages.line-profiler.dist

  :white_check_mark: 4 packages built:

- python313Packages.ubelt
- python313Packages.ubelt.dist
- python314Packages.ubelt
- python314Packages.ubelt.dist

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
  /nix/store/zgwbiyyl1dx01m5r9k9k8scny8nsx0k6-python3.13-ipython-9.7.0/lib/python3.13/site-packages/IPython/paths.py:66: UserWarning: IPython parent &#x27;/homeless-shelter&#x27; is not a writable location, using a temp directory.
    warn(&quot;IPython parent &#x27;{0}&#x27; is not a writable location,&quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_cython.py::test_recover_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
ERROR tests/test_cython.py::test_profile_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
============= 224 passed, 1 skipped, 1 warning, 2 errors in 31.80s =============</pre>

python314Packages.line-profiler
<pre>    warn(&quot;IPython parent &#x27;{0}&#x27; is not a writable location,&quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_complex_case.py::test_varied_complex_invocations - assert 21 &gt; 100
FAILED tests/test_sys_monitoring.py::test_wrapping_trace[True] - assert None is &lt;test_sys_monitoring.LineCallback object at 0xfffff1d9d310&gt;
FAILED tests/test_sys_monitoring.py::test_wrapping_trace[False] - assert None is &lt;test_sys_monitoring.LineCallback object at 0xfffff1d9e5d0&gt;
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
======= 13 failed, 211 passed, 1 skipped, 1 warning, 2 errors in 18.45s ========</pre>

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
  /nix/store/qmwqc1yzk31shlrwkfakq2swr15yddxb-python3.13-ipython-9.7.0/lib/python3.13/site-packages/IPython/paths.py:66: UserWarning: IPython parent &#x27;/homeless-shelter&#x27; is not a writable location, using a temp directory.
    warn(&quot;IPython parent &#x27;{0}&#x27; is not a writable location,&quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_cython.py::test_recover_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
ERROR tests/test_cython.py::test_profile_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
============= 224 passed, 1 skipped, 1 warning, 2 errors in 35.96s =============</pre>

python314Packages.line-profiler
<pre>  /nix/store/cx5bdndxmhn6k5chggn9cih4k126323n-python3.14-ipython-9.7.0/lib/python3.14/site-packages/IPython/paths.py:66: UserWarning: IPython parent &#x27;/homeless-shelter&#x27; is not a writable location, using a temp directory.
    warn(&quot;IPython parent &#x27;{0}&#x27; is not a writable location,&quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_sys_monitoring.py::test_wrapping_trace[True] - assert None is &lt;test_sys_monitoring.LineCallback object at 0x111e51810&gt;
FAILED tests/test_sys_monitoring.py::test_wrapping_trace[False] - assert None is &lt;test_sys_monitoring.LineCallback object at 0x111e52850&gt;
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
======= 12 failed, 212 passed, 1 skipped, 1 warning, 2 errors in 33.53s ========</pre>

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
  /nix/store/yd0900afkbpzhnhmzr4lh1690ncck710-python3.13-ipython-9.7.0/lib/python3.13/site-packages/IPython/paths.py:66: UserWarning: IPython parent &#x27;/homeless-shelter&#x27; is not a writable location, using a temp directory.
    warn(&quot;IPython parent &#x27;{0}&#x27; is not a writable location,&quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_cython.py::test_recover_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
ERROR tests/test_cython.py::test_profile_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
============= 224 passed, 1 skipped, 1 warning, 2 errors in 24.33s =============</pre>

python314Packages.line-profiler
<pre>  /nix/store/is8c5gn8raa51732n1j4dpsgbg9qz157-python3.14-ipython-9.7.0/lib/python3.14/site-packages/IPython/paths.py:66: UserWarning: IPython parent &#x27;/homeless-shelter&#x27; is not a writable location, using a temp directory.
    warn(&quot;IPython parent &#x27;{0}&#x27; is not a writable location,&quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_sys_monitoring.py::test_wrapping_trace[True] - assert None is &lt;test_sys_monitoring.LineCallback object at 0x10c8a1810&gt;
FAILED tests/test_sys_monitoring.py::test_wrapping_trace[False] - assert None is &lt;test_sys_monitoring.LineCallback object at 0x10c8a2850&gt;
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
======= 12 failed, 212 passed, 1 skipped, 1 warning, 2 errors in 28.75s ========</pre>
