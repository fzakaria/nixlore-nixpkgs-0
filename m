From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 4.6.0 -> 4.6.2
Date: Thu, 11 Dec 2025 04:20:16 +0000
Message-ID: <468799.c3640028477@nixpkgs.nixlore.dev>
In-Reply-To: <468799@nixpkgs.nixlore.dev>
References: <468799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468799#issuecomment-3640028477
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468799`
Commit: [`ab3482500029c8f05755e3270e2c0b5d70041389`](https://github.com/NixOS/nixpkgs/commit/ab3482500029c8f05755e3270e2c0b5d70041389) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ab3482500029c8f05755e3270e2c0b5d70041389..pull/468799/head))
Merge: [`480c50d28050ccee2df03b98b7f9d71085a91758`](https://github.com/NixOS/nixpkgs/commit/480c50d28050ccee2df03b98b7f9d71085a91758)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/20120579009

---
### `x86_64-linux`

  :white_check_mark: 24 packages built:

- compactor
- dbmonster
- hfinger
- hfinger.dist
- ostinato
- python312Packages.dissect-cobaltstrike
- python312Packages.dissect-cobaltstrike.dist
- python312Packages.manuf
- python312Packages.manuf.dist
- python312Packages.pyshark
- python312Packages.pyshark.dist
- python313Packages.dissect-cobaltstrike
- python313Packages.dissect-cobaltstrike.dist
- python313Packages.manuf
- python313Packages.manuf.dist
- python313Packages.pyshark
- python313Packages.pyshark.dist
- termshark
- tshark (wireshark-cli)
- tshark.dev (wireshark-cli.dev)
- wifite2
- wifite2.dist
- wireshark (wireshark-qt)
- wireshark.dev (wireshark-qt.dev)

---
### `aarch64-linux`

  :white_check_mark: 24 packages built:

- compactor
- dbmonster
- hfinger
- hfinger.dist
- ostinato
- python312Packages.dissect-cobaltstrike
- python312Packages.dissect-cobaltstrike.dist
- python312Packages.manuf
- python312Packages.manuf.dist
- python312Packages.pyshark
- python312Packages.pyshark.dist
- python313Packages.dissect-cobaltstrike
- python313Packages.dissect-cobaltstrike.dist
- python313Packages.manuf
- python313Packages.manuf.dist
- python313Packages.pyshark
- python313Packages.pyshark.dist
- termshark
- tshark (wireshark-cli)
- tshark.dev (wireshark-cli.dev)
- wifite2
- wifite2.dist
- wireshark (wireshark-qt)
- wireshark.dev (wireshark-qt.dev)

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python312Packages.dissect-cobaltstrike
- python312Packages.dissect-cobaltstrike.dist
- python312Packages.pyshark
- python312Packages.pyshark.dist
- python313Packages.dissect-cobaltstrike
- python313Packages.dissect-cobaltstrike.dist
- python313Packages.pyshark
- python313Packages.pyshark.dist

  :white_check_mark: 7 packages built:

- hfinger
- hfinger.dist
- termshark
- tshark (wireshark-cli)
- tshark.dev (wireshark-cli.dev)
- wireshark (wireshark-qt)
- wireshark.dev (wireshark-qt.dev)

---

Error logs: `x86_64-darwin`

python312Packages.pyshark
<pre>tests/test_cap_operations.py: 5 warnings
tests/test_packet_operations.py: 7 warnings
  /nix/store/978h7w9sbz3f6qi6ra4pp6prqflgqyqq-python3-3.12.12/lib/python3.12/asyncio/events.py:828: DeprecationWarning: &#x27;get_child_watcher&#x27; is deprecated as of Python 3.12 and will be removed in Python 3.14.
    return get_event_loop_policy().get_child_watcher()

../../../../store/10qbm884hnign19j4zfaxwiyw1pf16kj-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:475
  /nix/store/10qbm884hnign19j4zfaxwiyw1pf16kj-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /nix/build/nix-15850-1922475484/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/nix/build/nix-15850-1922475484/source/pytest-cache-files-mh1y9t3z&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../store/10qbm884hnign19j4zfaxwiyw1pf16kj-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:429
  /nix/store/10qbm884hnign19j4zfaxwiyw1pf16kj-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /nix/build/nix-15850-1922475484/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/nix/build/nix-15850-1922475484/source/pytest-cache-files-mm18xc6v&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR ../tests/capture/test_live_capture.py::test_get_dumpcap_interface_parameter[interfaces0-True] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/yvw152g4azznpcdndb3azr...
ERROR ../tests/capture/test_live_capture.py::test_get_dumpcap_interface_parameter[interfaces0-False] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/yvw152g4azznpcdndb3azr...
ERROR ../tests/capture/test_live_capture.py::test_get_dumpcap_interface_parameter[interfaces1-True] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/yvw152g4azznpcdndb3azr...
ERROR ../tests/capture/test_live_capture.py::test_get_dumpcap_interface_parameter[interfaces1-False] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/yvw152g4azznpcdndb3azr...
===== 67 passed, 2 deselected, 117 warnings, 4 errors in 158.83s (0:02:38) =====</pre>

python313Packages.pyshark
<pre>tests/test_cap_operations.py: 5 warnings
tests/test_packet_operations.py: 7 warnings
  /nix/store/84s01mzl74vh69aphpl3rf07pp49pkz0-python3-3.13.9/lib/python3.13/asyncio/events.py:842: DeprecationWarning: &#x27;get_child_watcher&#x27; is deprecated as of Python 3.12 and will be removed in Python 3.14.
    return get_event_loop_policy().get_child_watcher()

../../../../store/1c4312acvqqam02x5xmfzxqi80xsk1xx-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:475
  /nix/store/1c4312acvqqam02x5xmfzxqi80xsk1xx-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /nix/build/nix-15850-1922475485/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/nix/build/nix-15850-1922475485/source/pytest-cache-files-3h_ufl0h&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../store/1c4312acvqqam02x5xmfzxqi80xsk1xx-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:429
  /nix/store/1c4312acvqqam02x5xmfzxqi80xsk1xx-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /nix/build/nix-15850-1922475485/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/nix/build/nix-15850-1922475485/source/pytest-cache-files-rqcnd4cp&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR ../tests/capture/test_live_capture.py::test_get_dumpcap_interface_parameter[interfaces0-True] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/yvw152g4azznpcdndb3azr...
ERROR ../tests/capture/test_live_capture.py::test_get_dumpcap_interface_parameter[interfaces0-False] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/yvw152g4azznpcdndb3azr...
ERROR ../tests/capture/test_live_capture.py::test_get_dumpcap_interface_parameter[interfaces1-True] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/yvw152g4azznpcdndb3azr...
ERROR ../tests/capture/test_live_capture.py::test_get_dumpcap_interface_parameter[interfaces1-False] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/yvw152g4azznpcdndb3azr...
===== 67 passed, 2 deselected, 117 warnings, 4 errors in 81.97s (0:01:21) ======</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python312Packages.dissect-cobaltstrike
- python312Packages.dissect-cobaltstrike.dist
- python312Packages.pyshark
- python312Packages.pyshark.dist
- python313Packages.dissect-cobaltstrike
- python313Packages.dissect-cobaltstrike.dist
- python313Packages.pyshark
- python313Packages.pyshark.dist

  :white_check_mark: 7 packages built:

- hfinger
- hfinger.dist
- termshark
- tshark (wireshark-cli)
- tshark.dev (wireshark-cli.dev)
- wireshark (wireshark-qt)
- wireshark.dev (wireshark-qt.dev)

---

Error logs: `aarch64-darwin`

python312Packages.pyshark
<pre>tests/test_cap_operations.py: 5 warnings
tests/test_packet_operations.py: 7 warnings
  /nix/store/nrk1773m026hlgkk7vlpvc2s6zlwf1rh-python3-3.12.12/lib/python3.12/asyncio/events.py:828: DeprecationWarning: &#x27;get_child_watcher&#x27; is deprecated as of Python 3.12 and will be removed in Python 3.14.
    return get_event_loop_policy().get_child_watcher()

../../../../store/bdghf5p7l2mnv7wx6l6mz5x65mla7gvl-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:475
  /nix/store/bdghf5p7l2mnv7wx6l6mz5x65mla7gvl-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /nix/build/nix-5516-3080480883/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/nix/build/nix-5516-3080480883/source/pytest-cache-files-lz2f6hag&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../store/bdghf5p7l2mnv7wx6l6mz5x65mla7gvl-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:429
  /nix/store/bdghf5p7l2mnv7wx6l6mz5x65mla7gvl-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /nix/build/nix-5516-3080480883/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/nix/build/nix-5516-3080480883/source/pytest-cache-files-ciamrso_&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR ../tests/capture/test_live_capture.py::test_get_dumpcap_interface_parameter[interfaces0-True] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/l2lknvvja5jjgkqaypcwb8...
ERROR ../tests/capture/test_live_capture.py::test_get_dumpcap_interface_parameter[interfaces0-False] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/l2lknvvja5jjgkqaypcwb8...
ERROR ../tests/capture/test_live_capture.py::test_get_dumpcap_interface_parameter[interfaces1-True] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/l2lknvvja5jjgkqaypcwb8...
ERROR ../tests/capture/test_live_capture.py::test_get_dumpcap_interface_parameter[interfaces1-False] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/l2lknvvja5jjgkqaypcwb8...
========== 67 passed, 2 deselected, 117 warnings, 4 errors in 38.32s ===========</pre>

python313Packages.pyshark
<pre>tests/test_cap_operations.py: 5 warnings
tests/test_packet_operations.py: 7 warnings
  /nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/lib/python3.13/asyncio/events.py:842: DeprecationWarning: &#x27;get_child_watcher&#x27; is deprecated as of Python 3.12 and will be removed in Python 3.14.
    return get_event_loop_policy().get_child_watcher()

../../../../store/m5hrx2ah4vfvys1vr56gafcr7mp00z5j-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:475
  /nix/store/m5hrx2ah4vfvys1vr56gafcr7mp00z5j-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /nix/build/nix-5516-3080480884/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/nix/build/nix-5516-3080480884/source/pytest-cache-files-8fszxp_z&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../store/m5hrx2ah4vfvys1vr56gafcr7mp00z5j-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:429
  /nix/store/m5hrx2ah4vfvys1vr56gafcr7mp00z5j-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /nix/build/nix-5516-3080480884/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/nix/build/nix-5516-3080480884/source/pytest-cache-files-sotpucht&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR ../tests/capture/test_live_capture.py::test_get_dumpcap_interface_parameter[interfaces0-True] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/l2lknvvja5jjgkqaypcwb8...
ERROR ../tests/capture/test_live_capture.py::test_get_dumpcap_interface_parameter[interfaces0-False] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/l2lknvvja5jjgkqaypcwb8...
ERROR ../tests/capture/test_live_capture.py::test_get_dumpcap_interface_parameter[interfaces1-True] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/l2lknvvja5jjgkqaypcwb8...
ERROR ../tests/capture/test_live_capture.py::test_get_dumpcap_interface_parameter[interfaces1-False] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/l2lknvvja5jjgkqaypcwb8...
========== 67 passed, 2 deselected, 117 warnings, 4 errors in 32.40s ===========</pre>
