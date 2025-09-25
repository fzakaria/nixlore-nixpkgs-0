From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] espeak-ng: Fix cross-compiled issues
Date: Thu, 25 Sep 2025 07:18:01 +0000
Message-ID: <445958.c3332511041@nixpkgs.nixlore.dev>
In-Reply-To: <445958@nixpkgs.nixlore.dev>
References: <445958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445958#issuecomment-3332511041
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445958`
Commit: [`defabd7f1744a2ae1655fff02a26ea98832d5197`](https://github.com/NixOS/nixpkgs/commit/defabd7f1744a2ae1655fff02a26ea98832d5197) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/defabd7f1744a2ae1655fff02a26ea98832d5197..pull/445958/head))
Merge: [`55e6592af08d55d0aeb3e679c6d9ba6b1ec3593a`](https://github.com/NixOS/nixpkgs/commit/55e6592af08d55d0aeb3e679c6d9ba6b1ec3593a)

Logs: https://github.com/brianmcgillion/nixpkgs-review-gha/actions/runs/17999551261

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- calibre
- unbook

  :white_check_mark: 49 packages built:

- arcan
- arcan-all-wrapped
- arcan-wrapped
- arcan.dev
- arcan.lib
- arcan.man
- cat9-wrapped
- chickenPackages_5.chickenEggs.espeak
- durden-wrapped
- ekho
- emacspeak
- espeak (espeak-ng)
- espeakup
- gruut (python313Packages.gruut)
- gruut-ipa (python313Packages.gruut-ipa)
- gruut-ipa.dist (python313Packages.gruut-ipa.dist)
- gruut.dist (python313Packages.gruut.dist)
- jogger
- klavaro
- mob
- phonemizer (python313Packages.phonemizer)
- phonemizer.dist (python313Packages.phonemizer.dist)
- piper-tts
- piper-tts.dist
- pipeworld-wrapped
- prio-wrapped
- python312Packages.espeak-phonemizer
- python312Packages.espeak-phonemizer.dist
- python312Packages.gruut
- python312Packages.gruut-ipa
- python312Packages.gruut-ipa.dist
- python312Packages.gruut.dist
- python312Packages.kokoro
- python312Packages.kokoro.dist
- python312Packages.misaki
- python312Packages.misaki.dist
- python312Packages.phonemizer
- python312Packages.phonemizer.dist
- python313Packages.espeak-phonemizer
- python313Packages.espeak-phonemizer.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.misaki
- python313Packages.misaki.dist
- speechd
- wordbook
- wyoming-piper
- wyoming-piper.dist
- xarcan

---

Error logs: `x86_64-linux`

calibre
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/calibre-8.10.0/src/calibre/scraper/test_fetch_backend.py&quot;, line 96, in test_recipe_browser_qt
    self.do_recipe_browser_test(Browser)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/build/calibre-8.10.0/src/calibre/scraper/test_fetch_backend.py&quot;, line 159, in do_recipe_browser_test
    r = get(&#x27;/redirect&#x27;)
  File &quot;/build/calibre-8.10.0/src/calibre/scraper/test_fetch_backend.py&quot;, line 118, in get
    raw = res.read()
  File &quot;/build/calibre-8.10.0/src/calibre/scraper/qt.py&quot;, line 57, in read
    self._wait()
    ~~~~~~~~~~^^
  File &quot;/build/calibre-8.10.0/src/calibre/scraper/qt.py&quot;, line 52, in _wait
    raise ex
urllib.error.URLError: &lt;urlopen error NetworkError.RemoteHostClosedError: Connection closed&gt;

----------------------------------------------------------------------
Ran 343 tests in 140.207s

FAILED (errors=1, skipped=10)</pre>

---
### `aarch64-linux`

  :white_check_mark: 45 packages built:

- arcan
- arcan-all-wrapped
- arcan-wrapped
- arcan.dev
- arcan.lib
- arcan.man
- cat9-wrapped
- chickenPackages_5.chickenEggs.espeak
- durden-wrapped
- ekho
- emacspeak
- espeak (espeak-ng)
- espeakup
- gruut (python313Packages.gruut)
- gruut-ipa (python313Packages.gruut-ipa)
- gruut-ipa.dist (python313Packages.gruut-ipa.dist)
- gruut.dist (python313Packages.gruut.dist)
- jogger
- klavaro
- mob
- phonemizer (python313Packages.phonemizer)
- phonemizer.dist (python313Packages.phonemizer.dist)
- pipeworld-wrapped
- prio-wrapped
- python312Packages.espeak-phonemizer
- python312Packages.espeak-phonemizer.dist
- python312Packages.gruut
- python312Packages.gruut-ipa
- python312Packages.gruut-ipa.dist
- python312Packages.gruut.dist
- python312Packages.kokoro
- python312Packages.kokoro.dist
- python312Packages.misaki
- python312Packages.misaki.dist
- python312Packages.phonemizer
- python312Packages.phonemizer.dist
- python313Packages.espeak-phonemizer
- python313Packages.espeak-phonemizer.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.misaki
- python313Packages.misaki.dist
- speechd
- wordbook
- xarcan

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 15 packages built:

- chickenPackages_5.chickenEggs.espeak
- ekho
- espeak (espeak-ng)
- gruut (python313Packages.gruut)
- gruut-ipa (python313Packages.gruut-ipa)
- gruut-ipa.dist (python313Packages.gruut-ipa.dist)
- gruut.dist (python313Packages.gruut.dist)
- piper-tts
- piper-tts.dist
- python312Packages.gruut
- python312Packages.gruut-ipa
- python312Packages.gruut-ipa.dist
- python312Packages.gruut.dist
- wyoming-piper
- wyoming-piper.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 15 packages built:

- chickenPackages_5.chickenEggs.espeak
- ekho
- espeak (espeak-ng)
- gruut (python313Packages.gruut)
- gruut-ipa (python313Packages.gruut-ipa)
- gruut-ipa.dist (python313Packages.gruut-ipa.dist)
- gruut.dist (python313Packages.gruut.dist)
- piper-tts
- piper-tts.dist
- python312Packages.gruut
- python312Packages.gruut-ipa
- python312Packages.gruut-ipa.dist
- python312Packages.gruut.dist
- wyoming-piper
- wyoming-piper.dist
