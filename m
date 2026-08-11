From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ubelt: 1.4.1 -> 1.4.3
Date: Tue, 11 Aug 2026 03:27:21 +0000
Message-ID: <510730.c5248640995@nixpkgs.nixlore.dev>
In-Reply-To: <510730@nixpkgs.nixlore.dev>
References: <510730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510730#issuecomment-5248640995
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 510730`
Commit: `95509e4bcf46d62ef8836f07a22dba94702b7936`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.line-profiler
- python314Packages.line-profiler

  :white_check_mark: 2 packages built:

- python313Packages.ubelt
- python314Packages.ubelt

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.line-profiler
- python314Packages.line-profiler

  :white_check_mark: 2 packages built:

- python313Packages.ubelt
- python314Packages.ubelt

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.line-profiler
- python314Packages.line-profiler

  :white_check_mark: 2 packages built:

- python313Packages.ubelt
- python314Packages.ubelt

---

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
  /nix/store/ljrlljqsb2xwk7kh642y3ipgvkl9xhsv-python3.13-ipython-9.14.0/lib/python3.13/site-packages/IPython/paths.py:66: UserWarning: IPython parent &#x27;/homeless-shelter&#x27; is not a writable location, using a temp directory.
    warn(&quot;IPython parent &#x27;{0}&#x27; is not a writable location,&quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_cython.py::test_recover_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
ERROR tests/test_cython.py::test_profile_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
======== 224 passed, 1 skipped, 1 warning, 2 errors in 84.86s (0:01:24) ========</pre>

python314Packages.line-profiler
<pre>    warn(&quot;IPython parent &#x27;{0}&#x27; is not a writable location,&quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_complex_case.py::test_varied_complex_invocations - assert 21 &gt; 100
FAILED tests/test_sys_monitoring.py::test_wrapping_trace[True] - assert None is &lt;test_sys_monitoring.LineCallback object at 0x7ffff2155310&gt;
FAILED tests/test_sys_monitoring.py::test_wrapping_trace[False] - assert None is &lt;test_sys_monitoring.LineCallback object at 0x7ffff2155950&gt;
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
== 13 failed, 211 passed, 1 skipped, 1 warning, 2 errors in 83.63s (0:01:23) ===</pre>

---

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
  /nix/store/33rpby6r54gqvaqkr7v82qlrqpg2hc1c-python3.13-ipython-9.14.0/lib/python3.13/site-packages/IPython/paths.py:66: UserWarning: IPython parent &#x27;/homeless-shelter&#x27; is not a writable location, using a temp directory.
    warn(&quot;IPython parent &#x27;{0}&#x27; is not a writable location,&quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_cython.py::test_recover_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
ERROR tests/test_cython.py::test_profile_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
============= 224 passed, 1 skipped, 1 warning, 2 errors in 31.86s =============</pre>

python314Packages.line-profiler
<pre>    warn(&quot;IPython parent &#x27;{0}&#x27; is not a writable location,&quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_complex_case.py::test_varied_complex_invocations - assert 21 &gt; 100
FAILED tests/test_sys_monitoring.py::test_wrapping_trace[True] - assert None is &lt;test_sys_monitoring.LineCallback object at 0xfffff1acd310&gt;
FAILED tests/test_sys_monitoring.py::test_wrapping_trace[False] - assert None is &lt;test_sys_monitoring.LineCallback object at 0xfffff1acd950&gt;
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
======= 13 failed, 211 passed, 1 skipped, 1 warning, 2 errors in 34.20s ========</pre>

---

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
  /nix/store/bimvinq38md6kfxzn5r14bvksxlz6ibz-python3.13-ipython-9.14.0/lib/python3.13/site-packages/IPython/paths.py:66: UserWarning: IPython parent &#x27;/homeless-shelter&#x27; is not a writable location, using a temp directory.
    warn(&quot;IPython parent &#x27;{0}&#x27; is not a writable location,&quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_cython.py::test_recover_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
ERROR tests/test_cython.py::test_profile_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
============= 224 passed, 1 skipped, 1 warning, 2 errors in 26.00s =============</pre>

python314Packages.line-profiler
<pre>  /nix/store/f7z2niq7v268c8ngqqhksk3idjfpmljw-python3.14-ipython-9.14.0/lib/python3.14/site-packages/IPython/paths.py:66: UserWarning: IPython parent &#x27;/homeless-shelter&#x27; is not a writable location, using a temp directory.
    warn(&quot;IPython parent &#x27;{0}&#x27; is not a writable location,&quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_sys_monitoring.py::test_wrapping_trace[True] - assert None is &lt;test_sys_monitoring.LineCallback object at 0x109d1d450&gt;
FAILED tests/test_sys_monitoring.py::test_wrapping_trace[False] - assert None is &lt;test_sys_monitoring.LineCallback object at 0x109d1d950&gt;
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
======= 12 failed, 212 passed, 1 skipped, 1 warning, 2 errors in 27.81s ========</pre>
