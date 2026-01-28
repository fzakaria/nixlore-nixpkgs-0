From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpcap: move bluez to buildInputs
Date: Wed, 28 Jan 2026 12:31:34 +0000
Message-ID: <484708.c3811048088@nixpkgs.nixlore.dev>
In-Reply-To: <484708@nixpkgs.nixlore.dev>
References: <484708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484708#issuecomment-3811048088
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484708`
Commit: `9727147b45cdef6a3b51a969ab7e49147d9e61a0`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python314Packages.dissect-cobaltstrike
- python314Packages.dissect-cobaltstrike.dist
- python314Packages.pyshark
- python314Packages.pyshark.dist

  :white_check_mark: 26 packages built:

- compactor
- dbmonster
- ghost
- ghost.dist
- hfinger
- hfinger.dist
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
- tshark (wireshark-cli)
- tshark.dev (wireshark-cli.dev)
- wifite2
- wifite2.dist
- wireshark (wireshark-qt)
- wireshark.dev (wireshark-qt.dev)

---

Error logs: `x86_64-linux`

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
====== 6 failed, 36 passed, 1 deselected, 37 warnings, 30 errors in 1.85s ======</pre>

Note: `pyshark` also fails on master
