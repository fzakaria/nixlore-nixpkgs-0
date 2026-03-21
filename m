From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: remove qmake workaround since #493988 has landed on master
Date: Sat, 21 Mar 2026 15:47:10 +0000
Message-ID: <501603.c4103597853@nixpkgs.nixlore.dev>
In-Reply-To: <501603@nixpkgs.nixlore.dev>
References: <501603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501603#issuecomment-4103597853
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)
>
> Command: `nixpkgs-review pr 501603` Commit: [`9ae1fe8491a1ca8f79bf3e4246e587eb6f8b6c19`](https://github.com/NixOS/nixpkgs/commit/9ae1fe8491a1ca8f79bf3e4246e587eb6f8b6c19) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ae1fe8491a1ca8f79bf3e4246e587eb6f8b6c19..pull/501603/head)) Merge: [`0b256eff8144148960af2829bbb372dbc0224e0c`](https://github.com/NixOS/nixpkgs/commit/0b256eff8144148960af2829bbb372dbc0224e0c)
>
> Logs: https://github.com/ShadowRZ/nixpkgs-review-gha/actions/runs/23370313793
>
> ### `x86_64-linux`
> ✅ 4 packages built:
> ### `aarch64-linux`
> ❌ 1 package failed to build:
> * calibre-no-speech
>
> ✅ 3 packages built:
> Error logs: `aarch64-linux`
> calibre-no-speech
> ----------------------------------------------------------------------
> Traceback (most recent call last):
>   File "/build/calibre-9.4.0/src/calibre/scraper/test_fetch_backend.py", line 94, in test_recipe_browser_qt
>     self.do_recipe_browser_test(Browser)
>     ~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
>   File "/build/calibre-9.4.0/src/calibre/scraper/test_fetch_backend.py", line 157, in do_recipe_browser_test
>     r = get('/redirect')
>   File "/build/calibre-9.4.0/src/calibre/scraper/test_fetch_backend.py", line 116, in get
>     raw = res.read()
>   File "/build/calibre-9.4.0/src/calibre/scraper/qt.py", line 57, in read
>     self._wait()
>     ~~~~~~~~~~^^
>   File "/build/calibre-9.4.0/src/calibre/scraper/qt.py", line 52, in _wait
>     raise ex
> urllib.error.URLError: <urlopen error NetworkError.RemoteHostClosedError: Connection closed>
>
> Ran 347 tests in 87.014s
>
>
> FAILED (errors=1, skipped=10)
>
> ### `x86_64-darwin`
> ✅ _No rebuilds_
>
> ### `aarch64-darwin`
> ✅ _No rebuilds_

The failure is unrelated with my PR.
