From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 4.6.3 -> 4.6.4
Date: Thu, 26 Feb 2026 17:33:48 +0000
Message-ID: <494377.c3968121060@nixpkgs.nixlore.dev>
In-Reply-To: <494377@nixpkgs.nixlore.dev>
References: <494377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494377#issuecomment-3968121060
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 494377`
Commit: `ca8f86d4820f9e507fdce6d2fe5118924a060132`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- credslayer
- credslayer.dist
- qtwirediff

  :x: 5 packages failed to build:

- compactor
- python314Packages.dissect-cobaltstrike
- python314Packages.dissect-cobaltstrike.dist
- python314Packages.pyshark
- python314Packages.pyshark.dist

  :white_check_mark: 26 packages built:

- dbmonster
- ghost
- ghost.dist
- hfinger
- hfinger.dist
- nixpkgs-manual
- ostinato
- python313Packages.dissect-cobaltstrike
- python313Packages.dissect-cobaltstrike.dist
- python313Packages.manuf
- python313Packages.manuf.dist
- python313Packages.pex-entysec
- python313Packages.pex-entysec.dist
- python313Packages.pyshark
- python313Packages.pyshark.dist
- python314Packages.manuf
- python314Packages.manuf.dist
- python314Packages.pex-entysec
- python314Packages.pex-entysec.dist
- termshark
- tshark
- tshark.dev
- wifite2
- wifite2.dist
- wireshark
- wireshark.dev

---

Error logs: `x86_64-linux`

compactor
<pre># TOTAL: 30
# PASS:  29
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See ./test-suite.log for debugging.
Some test(s) failed.  Please report this to sara@sinodun.com,
together with the test-suite.log file (gzipped) and your system
information.  Thanks.
============================================================================
make[3]: *** [Makefile:2479: test-suite.log] Error 1
make[3]: Leaving directory &#x27;/build/source&#x27;
make[2]: *** [Makefile:2614: check-TESTS] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [Makefile:3035: check-am] Error 2
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:3038: check] Error 2</pre>

python314Packages.pyshark
<pre>ERROR ../tests/test_basic_parsing.py::test_layers[True] - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR ../tests/test_basic_parsing.py::test_layers[False] - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR ../tests/test_basic_parsing.py::test_ethernet[True] - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR ../tests/test_basic_parsing.py::test_ethernet[False] - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR ../tests/test_basic_parsing.py::test_icmp[True] - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR ../tests/test_basic_parsing.py::test_icmp[False] - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR ../tests/test_cap_operations.py::test_packet_callback_called_for_each_packet - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR ../tests/test_cap_operations.py::test_apply_on_packet_stops_on_timeout - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR ../tests/test_cap_operations.py::test_lazy_loading_of_packets_on_getitem - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR ../tests/test_cap_operations.py::test_lazy_loading_of_packet_does_not_recreate_packets - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR ../tests/test_cap_operations.py::test_filling_cap_in_increments - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR ../tests/test_cap_operations.py::test_iterate_empty_psml_capture - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR ../tests/test_packet_operations.py::test_can_access_layer[&lt;lambda&gt;0] - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR ../tests/test_packet_operations.py::test_can_access_layer[&lt;lambda&gt;1] - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR ../tests/test_packet_operations.py::test_can_access_layer[&lt;lambda&gt;2] - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR ../tests/test_packet_operations.py::test_can_access_layer[&lt;lambda&gt;3] - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR ../tests/test_packet_operations.py::test_packet_contains_layer - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR ../tests/test_packet_operations.py::test_raw_mode - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR ../tests/test_packet_operations.py::test_frame_info_access - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
====== 6 failed, 36 passed, 1 deselected, 37 warnings, 30 errors in 1.41s ======</pre>
