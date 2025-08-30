From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.flask-babel: 4.0.0 -> 4.1.0
Date: Sat, 30 Aug 2025 20:16:21 +0000
Message-ID: <436306.c3239520535@nixpkgs.nixlore.dev>
In-Reply-To: <436306@nixpkgs.nixlore.dev>
References: <436306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436306#issuecomment-3239520535
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 436306`
Commit: [`6ecd2b1f7850efba6fc8fcbfc5215459e0926bff`](https://github.com/NixOS/nixpkgs/commit/6ecd2b1f7850efba6fc8fcbfc5215459e0926bff) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6ecd2b1f7850efba6fc8fcbfc5215459e0926bff..pull/436306/head))
Merge: [`a3a2da3d34efacf19ec7b42ebaa01596d3cb761e`](https://github.com/NixOS/nixpkgs/commit/a3a2da3d34efacf19ec7b42ebaa01596d3cb761e)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/17347787376

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- apache-airflow
- apache-airflow.dist

  :white_check_mark: 28 packages built:

- calibre-web
- calibre-web.dist
- fava
- fava.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- octoprint
- octoprint.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- pyload-ng
- pyload-ng.dist
- python312Packages.flask-babel
- python312Packages.flask-babel.dist
- python312Packages.flask-babel.doc
- python312Packages.flask-security
- python312Packages.flask-security.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python313Packages.flask-babel
- python313Packages.flask-babel.dist
- python313Packages.flask-babel.doc
- python313Packages.flask-security
- python313Packages.flask-security.dist
- searxng
- searxng.dist

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- apache-airflow
- apache-airflow.dist

  :white_check_mark: 28 packages built:

- calibre-web
- calibre-web.dist
- fava
- fava.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- octoprint
- octoprint.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- pyload-ng
- pyload-ng.dist
- python312Packages.flask-babel
- python312Packages.flask-babel.dist
- python312Packages.flask-babel.doc
- python312Packages.flask-security
- python312Packages.flask-security.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python313Packages.flask-babel
- python313Packages.flask-babel.dist
- python313Packages.flask-babel.doc
- python313Packages.flask-security
- python313Packages.flask-security.dist
- searxng
- searxng.dist

---
### `x86_64-darwin` (sandbox = true)

  :fast_forward: 2 packages marked as broken and skipped:

- apache-airflow
- apache-airflow.dist

  :x: 26 packages failed to build:

- calibre-web
- calibre-web.dist
- fava
- fava.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- octoprint
- octoprint.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- python312Packages.flask-babel
- python312Packages.flask-babel.dist
- python312Packages.flask-babel.doc
- python312Packages.flask-security
- python312Packages.flask-security.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python313Packages.flask-babel
- python313Packages.flask-babel.dist
- python313Packages.flask-babel.doc
- python313Packages.flask-security
- python313Packages.flask-security.dist
- searxng
- searxng.dist

---

Error logs: `x86_64-darwin`

python312Packages.flask-babel
<pre>        )

        b.init_app(app)

        with app.test_request_context():
            translations = b.list_translations()

            assert len(translations) == 4
&gt;           assert str(translations[0]) == &quot;de&quot;
E           AssertionError: assert &#x27;ja&#x27; == &#x27;de&#x27;
E
E             - de
E             + ja

tests/test_integration.py:44: AssertionError
=========================== short test summary info ============================
FAILED tests/test_gettext.py::test_list_translations - AssertionError: assert &#x27;ja&#x27; == &#x27;de&#x27;
FAILED tests/test_gettext.py::test_list_translations_default_locale_exists - AssertionError: assert &#x27;ja&#x27; == &#x27;de&#x27;
FAILED tests/test_integration.py::test_multiple_directories - AssertionError: assert &#x27;ja&#x27; == &#x27;de&#x27;
========================= 3 failed, 30 passed in 1.59s =========================</pre>

python313Packages.flask-babel
<pre>        )

        b.init_app(app)

        with app.test_request_context():
            translations = b.list_translations()

            assert len(translations) == 4
&gt;           assert str(translations[0]) == &quot;de&quot;
E           AssertionError: assert &#x27;ja&#x27; == &#x27;de&#x27;
E
E             - de
E             + ja

tests/test_integration.py:44: AssertionError
=========================== short test summary info ============================
FAILED tests/test_gettext.py::test_list_translations - AssertionError: assert &#x27;ja&#x27; == &#x27;de&#x27;
FAILED tests/test_gettext.py::test_list_translations_default_locale_exists - AssertionError: assert &#x27;ja&#x27; == &#x27;de&#x27;
FAILED tests/test_integration.py::test_multiple_directories - AssertionError: assert &#x27;ja&#x27; == &#x27;de&#x27;
========================= 3 failed, 30 passed in 1.40s =========================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 2 packages marked as broken and skipped:

- apache-airflow
- apache-airflow.dist

  :x: 26 packages failed to build:

- calibre-web
- calibre-web.dist
- fava
- fava.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- octoprint
- octoprint.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- python312Packages.flask-babel
- python312Packages.flask-babel.dist
- python312Packages.flask-babel.doc
- python312Packages.flask-security
- python312Packages.flask-security.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python313Packages.flask-babel
- python313Packages.flask-babel.dist
- python313Packages.flask-babel.doc
- python313Packages.flask-security
- python313Packages.flask-security.dist
- searxng
- searxng.dist

---

Error logs: `aarch64-darwin`

python312Packages.flask-babel
<pre>        )

        b.init_app(app)

        with app.test_request_context():
            translations = b.list_translations()

            assert len(translations) == 4
&gt;           assert str(translations[0]) == &quot;de&quot;
E           AssertionError: assert &#x27;ja&#x27; == &#x27;de&#x27;
E
E             - de
E             + ja

tests/test_integration.py:44: AssertionError
=========================== short test summary info ============================
FAILED tests/test_gettext.py::test_list_translations - AssertionError: assert &#x27;ja&#x27; == &#x27;de&#x27;
FAILED tests/test_gettext.py::test_list_translations_default_locale_exists - AssertionError: assert &#x27;ja&#x27; == &#x27;de&#x27;
FAILED tests/test_integration.py::test_multiple_directories - AssertionError: assert &#x27;ja&#x27; == &#x27;de&#x27;
========================= 3 failed, 30 passed in 0.85s =========================</pre>

python313Packages.flask-babel
<pre>        )

        b.init_app(app)

        with app.test_request_context():
            translations = b.list_translations()

            assert len(translations) == 4
&gt;           assert str(translations[0]) == &quot;de&quot;
E           AssertionError: assert &#x27;ja&#x27; == &#x27;de&#x27;
E
E             - de
E             + ja

tests/test_integration.py:44: AssertionError
=========================== short test summary info ============================
FAILED tests/test_gettext.py::test_list_translations - AssertionError: assert &#x27;ja&#x27; == &#x27;de&#x27;
FAILED tests/test_gettext.py::test_list_translations_default_locale_exists - AssertionError: assert &#x27;ja&#x27; == &#x27;de&#x27;
FAILED tests/test_integration.py::test_multiple_directories - AssertionError: assert &#x27;ja&#x27; == &#x27;de&#x27;
========================= 3 failed, 30 passed in 0.93s =========================</pre>
