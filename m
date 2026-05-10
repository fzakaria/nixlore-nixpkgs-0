From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] podofo: refactor version naming, drop 0.9, make scribus use up-to-date podofo, join config into one, use lib.cmakeBool, nixpkgs-vet
Date: Sun, 10 May 2026 18:48:10 +0000
Message-ID: <518091.c4416059310@nixpkgs.nixlore.dev>
In-Reply-To: <518091@nixpkgs.nixlore.dev>
References: <518091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518091#issuecomment-4416059310
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 518091`
Commit: `bdcc71f661a2d49ce0763988e92ecb78b1dd23c2`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- calibre-no-speech

  :white_check_mark: 19 packages built:

- calibre
- cie-middleware-linux
- convertx
- gimagereader
- gimagereader-qt
- horizon-eda
- krename
- pdfmixtool
- podofo
- podofo.dev
- podofo0
- podofo0.dev
- python313Packages.horizon-eda
- python314Packages.horizon-eda
- scribus
- sla2pdf
- sla2pdf.dist
- tests.config-nix-unit
- unbook

---

Error logs: `x86_64-linux`

calibre-no-speech
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/calibre-9.8.0/src/calibre/scraper/test_fetch_backend.py&quot;, line 94, in test_recipe_browser_qt
    self.do_recipe_browser_test(Browser)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/build/calibre-9.8.0/src/calibre/scraper/test_fetch_backend.py&quot;, line 157, in do_recipe_browser_test
    r = get(&#x27;/redirect&#x27;)
  File &quot;/build/calibre-9.8.0/src/calibre/scraper/test_fetch_backend.py&quot;, line 116, in get
    raw = res.read()
  File &quot;/build/calibre-9.8.0/src/calibre/scraper/qt.py&quot;, line 57, in read
    self._wait()
    ~~~~~~~~~~^^
  File &quot;/build/calibre-9.8.0/src/calibre/scraper/qt.py&quot;, line 52, in _wait
    raise ex
urllib.error.URLError: &lt;urlopen error NetworkError.RemoteHostClosedError: Connection closed&gt;

----------------------------------------------------------------------
Ran 381 tests in 101.489s

FAILED (errors=1, skipped=11)</pre>
