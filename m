From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: use Lua 5.5
Date: Mon, 05 Oct 2026 15:31:56 +0000
Message-ID: <570528.c5997670912@nixpkgs.nixlore.dev>
In-Reply-To: <570528@nixpkgs.nixlore.dev>
References: <570528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570528#issuecomment-5997670912
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 570528`
Commit: `5830ffa5dcd9f517fe8cfc7b42f39296746d69d0`

---
### `x86_64-linux`

  ✅ 22 packages built:

- compactor
- airgorah
- hfinger
- ostinato
- dbmonster
- python313Packages.manuf
- ghost
- python313Packages.pyshark
- python313Packages.dissect-cobaltstrike
- python313Packages.pex-entysec
- python314Packages.manuf
- python313Packages.python-roborock
- python314Packages.pyshark
- python314Packages.dissect-cobaltstrike
- qtwirediff
- termshark
- python314Packages.python-roborock
- tshark (wireshark-cli)
- wifite2
- python314Packages.pex-entysec
- wireshark
- tests.home-assistant-components.roborock

---
### `aarch64-linux`

  ✅ 22 packages built:

- airgorah
- ghost
- hfinger
- ostinato
- python313Packages.dissect-cobaltstrike
- python313Packages.manuf
- python313Packages.pex-entysec
- python313Packages.pyshark
- python313Packages.python-roborock
- python314Packages.dissect-cobaltstrike
- python314Packages.manuf
- python314Packages.pex-entysec
- python314Packages.pyshark
- python314Packages.python-roborock
- qtwirediff
- termshark
- compactor
- tshark (wireshark-cli)
- wifite2
- dbmonster
- wireshark
- tests.home-assistant-components.roborock

---
### `aarch64-darwin`

  ❌ 6 packages failed to build:

- python313Packages.pyshark
- python313Packages.python-roborock
- python313Packages.dissect-cobaltstrike
- python314Packages.pyshark
- python314Packages.dissect-cobaltstrike
- python314Packages.python-roborock

  ✅ 4 packages built:

- hfinger
- termshark
- tshark (wireshark-cli)
- wireshark

---

python313Packages.pyshark
<pre>=============================== warnings summary ===============================
tests/capture/test_capture.py::test_capture_gets_decoding_parameters
  /nix/var/nix/builds/nix-47854-3695130163/source/src/pyshark/capture/capture.py:188: DeprecationWarning: There is no current event loop
    self.eventloop = asyncio.get_event_loop()

../../../../../../store/biljjdj71a2rsk1mza945y9j87fw8v5d-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:469
  /nix/store/biljjdj71a2rsk1mza945y9j87fw8v5d-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:469: PytestCacheWarning: could not create cache path /nix/var/nix/builds/nix-47854-3695130163/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/nix/var/nix/builds/nix-47854-3695130163/source/pytest-cache-files-adveipr_&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../../../store/biljjdj71a2rsk1mza945y9j87fw8v5d-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:423
  /nix/store/biljjdj71a2rsk1mza945y9j87fw8v5d-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:423: PytestCacheWarning: could not create cache path /nix/var/nix/builds/nix-47854-3695130163/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/nix/var/nix/builds/nix-47854-3695130163/source/pytest-cache-files-8nlrboqz&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR ../tests/capture/test_live_capture.py::test_get_dumpcap_interface_parameter[interfaces0-True] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/zkqjlmv93aw42nw2s31npf...
ERROR ../tests/capture/test_live_capture.py::test_get_dumpcap_interface_parameter[interfaces0-False] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/zkqjlmv93aw42nw2s31npf...
ERROR ../tests/capture/test_live_capture.py::test_get_dumpcap_interface_parameter[interfaces1-True] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/zkqjlmv93aw42nw2s31npf...
ERROR ../tests/capture/test_live_capture.py::test_get_dumpcap_interface_parameter[interfaces1-False] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/zkqjlmv93aw42nw2s31npf...
=========== 67 passed, 2 deselected, 3 warnings, 4 errors in 13.14s ============</pre>

python314Packages.pyshark
<pre>                                         output=stdout, stderr=stderr)
E               subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/zkqjlmv93aw42nw2s31npf8032dr7kp5-wireshark-cli-4.6.9/bin/tshark&#x27;, &#x27;-D&#x27;]&#x27; returned non-zero exit status 13.

/nix/store/0kcws5blwbdyxqxjd1w8hjipz61xny3k-python3-3.14.7/lib/python3.14/subprocess.py:578: CalledProcessError
=============================== warnings summary ===============================
../../../../../../store/cp1hsk9pigafw8kz9xpa6s697019hlq1-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:469
  /nix/store/cp1hsk9pigafw8kz9xpa6s697019hlq1-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:469: PytestCacheWarning: could not create cache path /nix/var/nix/builds/nix-84464-2430055130/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/nix/var/nix/builds/nix-84464-2430055130/source/pytest-cache-files-606tim1z&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../../../store/cp1hsk9pigafw8kz9xpa6s697019hlq1-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:423
  /nix/store/cp1hsk9pigafw8kz9xpa6s697019hlq1-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:423: PytestCacheWarning: could not create cache path /nix/var/nix/builds/nix-84464-2430055130/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/nix/var/nix/builds/nix-84464-2430055130/source/pytest-cache-files-0wdcuckd&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR ../tests/capture/test_live_capture.py::test_get_dumpcap_interface_parameter[interfaces0-True] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/zkqjlmv93aw42nw2s31npf...
ERROR ../tests/capture/test_live_capture.py::test_get_dumpcap_interface_parameter[interfaces0-False] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/zkqjlmv93aw42nw2s31npf...
ERROR ../tests/capture/test_live_capture.py::test_get_dumpcap_interface_parameter[interfaces1-True] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/zkqjlmv93aw42nw2s31npf...
ERROR ../tests/capture/test_live_capture.py::test_get_dumpcap_interface_parameter[interfaces1-False] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/zkqjlmv93aw42nw2s31npf...
=========== 66 passed, 3 deselected, 2 warnings, 4 errors in 14.94s ============</pre>
