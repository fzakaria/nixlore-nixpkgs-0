From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wireshark: 4.6.2 -> 4.6.3
Date: Sat, 17 Jan 2026 13:04:12 +0000
Message-ID: <481020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481020
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes:
https://www.wireshark.org/security/wnpa-sec-2026-01.html
https://www.wireshark.org/security/wnpa-sec-2026-02.html
https://www.wireshark.org/security/wnpa-sec-2026-03.html
https://www.wireshark.org/security/wnpa-sec-2026-04.html

Changes:
https://www.wireshark.org/docs/relnotes/wireshark-4.6.3.html

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481020`
Commit: `4a15db1fb5408cca5a3b25f45d34ee88b2e28ec3`

---
### `aarch64-linux`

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

Error logs: `aarch64-linux`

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
====== 6 failed, 36 passed, 1 deselected, 37 warnings, 30 errors in 3.79s ======</pre>

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/481020
base-commit: 81b945e3189304f73cc727cf0b75c8d197373421
