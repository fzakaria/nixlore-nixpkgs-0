From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: remove qmake workaround since #493988 has landed on master
Date: Sat, 21 Mar 2026 08:38:16 +0000
Message-ID: <501603.c4102848452@nixpkgs.nixlore.dev>
In-Reply-To: <501603@nixpkgs.nixlore.dev>
References: <501603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501603#issuecomment-4102848452
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501603`
Commit: [`9ae1fe8491a1ca8f79bf3e4246e587eb6f8b6c19`](https://github.com/NixOS/nixpkgs/commit/9ae1fe8491a1ca8f79bf3e4246e587eb6f8b6c19) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ae1fe8491a1ca8f79bf3e4246e587eb6f8b6c19..pull/501603/head))
Merge: [`0b256eff8144148960af2829bbb372dbc0224e0c`](https://github.com/NixOS/nixpkgs/commit/0b256eff8144148960af2829bbb372dbc0224e0c)

Logs: https://github.com/ShadowRZ/nixpkgs-review-gha/actions/runs/23370313793

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- calibre
- calibre-no-speech
- convertx
- unbook

---
### `aarch64-linux`

  :x: 1 package failed to build:

- calibre-no-speech

  :white_check_mark: 3 packages built:

- calibre
- convertx
- unbook

---

Error logs: `aarch64-linux`

calibre-no-speech
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/calibre-9.4.0/src/calibre/scraper/test_fetch_backend.py&quot;, line 94, in test_recipe_browser_qt
    self.do_recipe_browser_test(Browser)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/build/calibre-9.4.0/src/calibre/scraper/test_fetch_backend.py&quot;, line 157, in do_recipe_browser_test
    r = get(&#x27;/redirect&#x27;)
  File &quot;/build/calibre-9.4.0/src/calibre/scraper/test_fetch_backend.py&quot;, line 116, in get
    raw = res.read()
  File &quot;/build/calibre-9.4.0/src/calibre/scraper/qt.py&quot;, line 57, in read
    self._wait()
    ~~~~~~~~~~^^
  File &quot;/build/calibre-9.4.0/src/calibre/scraper/qt.py&quot;, line 52, in _wait
    raise ex
urllib.error.URLError: &lt;urlopen error NetworkError.RemoteHostClosedError: Connection closed&gt;

----------------------------------------------------------------------
Ran 347 tests in 87.014s

FAILED (errors=1, skipped=10)</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
