From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiokef: migrate to pyproject
Date: Thu, 28 May 2026 07:03:09 +0000
Message-ID: <525021.c4561551322@nixpkgs.nixlore.dev>
In-Reply-To: <525021@nixpkgs.nixlore.dev>
References: <525021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525021#issuecomment-4561551322
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525021`
Commit: `6648ba71f122bc66a1545e6c382659e573f8e668`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- python314Packages.aiokef

  :white_check_mark: 1 package built:

- python313Packages.aiokef

---

python314Packages.aiokef
<pre>E           RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.

/nix/store/zrx2128nk8aadnvhjc3n8za9hw08hqx9-python3-3.14.4/lib/python3.14/asyncio/events.py:715: RuntimeError
=============================== warnings summary ===============================
tests/test_aiokef.py::test_import
  /build/source/aiokef/aiokef.py:319: SyntaxWarning: &#x27;return&#x27; in a &#x27;finally&#x27; block
    return data

tests/test_aiokef.py::test_import
  /build/source/aiokef/aiokef.py:680: SyntaxWarning: &#x27;return&#x27; in a &#x27;finally&#x27; block
    return self._comm._is_online

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 5 durations ==============================
0.04s call     tests/test_aiokef.py::test_import

(2 durations &lt; 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/test_aiokef.py::test_import - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
======================== 1 failed, 2 warnings in 0.09s =========================</pre>
