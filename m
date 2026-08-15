From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.httpx-socks: 0.11.0 -> 0.13.1
Date: Sat, 15 Aug 2026 11:36:19 +0000
Message-ID: <552880.c5302041875@nixpkgs.nixlore.dev>
In-Reply-To: <552880@nixpkgs.nixlore.dev>
References: <552880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552880#issuecomment-5302041875
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552880`
Commit: `aa8b053c31642fe5c0d05f52008dfddbc5cafe48`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- upsies

  :white_check_mark: 7 packages built:

- python313Packages.aiobtclientapi
- python313Packages.aiobtclientrpc
- python313Packages.httpx-socks
- python314Packages.aiobtclientapi
- python314Packages.aiobtclientrpc
- python314Packages.httpx-socks
- searxng

---

upsies
<pre>                torrent._get_exclude_regexs(exclude)
        else:
            return_value = torrent._get_exclude_regexs(exclude)
&gt;           assert return_value == exp_result
E           AssertionError: assert [re.compile(&#x27;...ile(&#x27;.*.foo&#x27;)] == [re.compile(&#x27;...ile(&#x27;.*.foo&#x27;)]
E
E             At index 0 diff: re.compile(&#x27;(?s:.*\\.txt)\\z&#x27;, re.IGNORECASE) != re.compile(&#x27;(?s:.*\\.txt)\\Z&#x27;, re.IGNORECASE)
E             Use -v to get more diff

tests/utils_test/torrent_test.py:217: AssertionError
=============================== warnings summary ===============================
upsies/jobs/mediainfo.py:234
  /build/source/upsies/jobs/mediainfo.py:234: SyntaxWarning: &#x27;return&#x27; in a &#x27;finally&#x27; block
    return mediainfo_report

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/utils_test/torrent_test.py::test_get_exclude_regexs[[&#x27;*.txt&#x27;, re.compile(&#x27;.*.foo&#x27;)]-[re.compile(&#x27;(?s:.*\\\\.txt)\\\\Z&#x27;, re.IGNORECASE), re.compile(&#x27;.*.foo&#x27;)]] - AssertionError: assert [re.compile(&#x27;...ile(&#x27;.*.foo&#x27;)] == [re.compile(&#x27;...il...
FAILED tests/utils_test/torrent_test.py::test_get_exclude_regexs[[&#x27;*.txt&#x27;, Regex(&#x27;.*.foo&#x27;)]-[re.compile(&#x27;(?s:.*\\\\.txt)\\\\Z&#x27;, re.IGNORECASE), re.compile(&#x27;.*.foo&#x27;)]] - AssertionError: assert [re.compile(&#x27;...ile(&#x27;.*.foo&#x27;)] == [re.compile(&#x27;...il...
============ 2 failed, 10625 passed, 1 warning in 123.31s (0:02:03) ============</pre>
