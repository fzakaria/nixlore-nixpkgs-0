From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.textual: 6.4.0 -> 6.5.0
Date: Sat, 01 Nov 2025 12:25:42 +0000
Message-ID: <457519.c3476338427@nixpkgs.nixlore.dev>
In-Reply-To: <457519@nixpkgs.nixlore.dev>
References: <457519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457519#issuecomment-3476338427
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 457519`
Commit: `db11048f00b48782cebadb9967cd479c614e1429`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- harlequin
- harlequin.dist
- python312Packages.textual-textarea
- python312Packages.textual-textarea.dist
- python313Packages.textual-textarea
- python313Packages.textual-textarea.dist

  :white_check_mark: 90 packages built:

- bagels
- bagels.dist
- browsr
- browsr.dist
- dooit
- dooit-extras
- dooit-extras.dist
- dooit.dist
- frogmouth
- frogmouth.dist
- isd
- isd.dist
- isponsorblocktv
- isponsorblocktv.dist
- jiratui
- jiratui.dist
- memray
- memray.dist
- mutmut
- mutmut.dist
- oterm
- oterm.dist
- posting
- posting.dist
- python312Packages.manifestoo
- python312Packages.manifestoo.dist
- python312Packages.pytest-textual-snapshot
- python312Packages.pytest-textual-snapshot.dist
- python312Packages.textual
- python312Packages.textual-autocomplete
- python312Packages.textual-autocomplete.dist
- python312Packages.textual-dev
- python312Packages.textual-dev.dist
- python312Packages.textual-fastdatatable
- python312Packages.textual-fastdatatable.dist
- python312Packages.textual-serve
- python312Packages.textual-serve.dist
- python312Packages.textual-slider
- python312Packages.textual-slider.dist
- python312Packages.textual-universal-directorytree
- python312Packages.textual-universal-directorytree.dist
- python312Packages.textual.dist
- python312Packages.tt-flash
- python312Packages.tt-flash.dist
- python312Packages.tt-tools-common
- python312Packages.tt-tools-common.dist
- python313Packages.manifestoo
- python313Packages.manifestoo.dist
- python313Packages.pytest-textual-snapshot
- python313Packages.pytest-textual-snapshot.dist
- python313Packages.textual
- python313Packages.textual-autocomplete
- python313Packages.textual-autocomplete.dist
- python313Packages.textual-dev
- python313Packages.textual-dev.dist
- python313Packages.textual-fastdatatable
- python313Packages.textual-fastdatatable.dist
- python313Packages.textual-serve
- python313Packages.textual-serve.dist
- python313Packages.textual-slider
- python313Packages.textual-slider.dist
- python313Packages.textual-universal-directorytree
- python313Packages.textual-universal-directorytree.dist
- python313Packages.textual.dist
- python313Packages.tt-flash
- python313Packages.tt-flash.dist
- python313Packages.tt-tools-common
- python313Packages.tt-tools-common.dist
- rexi
- rexi.dist
- rich-cli
- rich-cli.dist
- smassh
- smassh.dist
- streamcontroller
- tftui
- tftui.dist
- toolong
- toolong.dist
- tt-burnin
- tt-burnin.dist
- tt-smi
- tt-smi.dist
- tt-system-tools
- tt-topology
- tt-topology.dist
- upiano
- upiano.dist
- wsrepl
- wsrepl.dist

---

Error logs: `x86_64-linux`

python312Packages.textual-textarea
<pre>Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7ffff4486d40&gt;))
Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7ffff4486d40&gt;))
Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7ffff4486d40&gt;))
Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7ffff4486d40&gt;))
Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7ffff4486d40&gt;))
Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7ffff4486d40&gt;))
Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7ffff4486d40&gt;))
Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7ffff4486d40&gt;))
Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7ffff4486de0&gt;))
Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7ffff4486de0&gt;))
Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7ffff4486de0&gt;))
Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7ffff4486de0&gt;))
Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7ffff4486de0&gt;))
Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7ffff4486de0&gt;))
Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7ffff4486de0&gt;))
Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7ffff4486de0&gt;))
=========================== short test summary info ============================
FAILED tests/functional_tests/test_autocomplete.py::test_autocomplete - AssertionError: assert None == &#x27;word&#x27;
FAILED tests/functional_tests/test_autocomplete.py::test_autocomplete_with_types - AssertionError: assert None == &#x27;word&#x27;
======================== 2 failed, 103 passed in 47.67s ========================</pre>

python313Packages.textual-textarea
<pre>Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7fffef3222a0&gt;))
Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7fffef3222a0&gt;))
Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7fffef3222a0&gt;))
Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7fffef3222a0&gt;))
Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7fffef3222a0&gt;))
Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7fffef3222a0&gt;))
Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7fffef3222a0&gt;))
Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7fffef3222a0&gt;))
Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7fffef321ee0&gt;))
Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7fffef321ee0&gt;))
Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7fffef321ee0&gt;))
Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7fffef321ee0&gt;))
Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7fffef321ee0&gt;))
Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7fffef321ee0&gt;))
Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7fffef321ee0&gt;))
Callback(callback=functools.partial(&lt;function Pilot._wait_for_screen.&lt;locals&gt;.decrement_counter at 0x7fffef321ee0&gt;))
=========================== short test summary info ============================
FAILED tests/functional_tests/test_autocomplete.py::test_autocomplete - AssertionError: assert None == &#x27;word&#x27;
FAILED tests/functional_tests/test_autocomplete.py::test_autocomplete_with_types - AssertionError: assert None == &#x27;word&#x27;
======================== 2 failed, 103 passed in 47.23s ========================</pre>
