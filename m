From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bower: Migrate to fetchYarnDeps
Date: Wed, 27 Aug 2025 19:51:13 +0000
Message-ID: <437344.c3229550232@nixpkgs.nixlore.dev>
In-Reply-To: <437344@nixpkgs.nixlore.dev>
References: <437344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437344#issuecomment-3229550232
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 437344`
Commit: [`ea2bae55c6c907c6f226782c433d0ec0cedadc46`](https://github.com/NixOS/nixpkgs/commit/ea2bae55c6c907c6f226782c433d0ec0cedadc46) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea2bae55c6c907c6f226782c433d0ec0cedadc46..pull/437344/head))
Merge: [`66560eacb07a6c8705c3221f8a2fbd51997421bd`](https://github.com/NixOS/nixpkgs/commit/66560eacb07a6c8705c3221f8a2fbd51997421bd)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/17276699790

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- mediagoblin
- mediagoblin.dist

  :white_check_mark: 1 package built:

- bower

---

Error logs: `x86_64-linux`

mediagoblin
<pre>
mediagoblin/tests/test_api.py: 11 warnings
mediagoblin/tests/test_openid.py: 2 warnings
mediagoblin/tests/test_pdf.py: 1 warning
mediagoblin/tests/test_piwigo.py: 1 warning
mediagoblin/tests/test_pluginapi.py: 7 warnings
mediagoblin/tests/test_reporting.py: 1 warning
mediagoblin/tests/test_response.py: 4 warnings
mediagoblin/tests/test_session.py: 1 warning
mediagoblin/tests/test_staticdirect.py: 1 warning
mediagoblin/tests/test_storage.py: 13 warnings
mediagoblin/tests/test_submission.py: 11 warnings
mediagoblin/tests/test_subtitles.py: 3 warnings
mediagoblin/tests/test_video.py: 1 warning
mediagoblin/tests/test_workbench.py: 4 warnings
  /nix/store/s1yyijwwm8yx8aqj3ncz6vk0j8yk6i26-python3.13-py-1.11.0/lib/python3.13/site-packages/py/_process/forkedfunc.py:45: DeprecationWarning: This process (pid=3410) is multi-threaded, use of fork() may lead to deadlocks in the child.
    pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============ 2 failed, 184 passed, 191 warnings in 60.71s (0:01:00) ============</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- mediagoblin
- mediagoblin.dist

  :white_check_mark: 1 package built:

- bower

---

Error logs: `aarch64-linux`

mediagoblin
<pre>mediagoblin/tests/test_piwigo.py: 1 warning
mediagoblin/tests/test_pluginapi.py: 7 warnings
mediagoblin/tests/test_reporting.py: 1 warning
mediagoblin/tests/test_response.py: 4 warnings
mediagoblin/tests/test_session.py: 1 warning
mediagoblin/tests/test_staticdirect.py: 1 warning
mediagoblin/tests/test_storage.py: 13 warnings
mediagoblin/tests/test_submission.py: 11 warnings
mediagoblin/tests/test_subtitles.py: 3 warnings
mediagoblin/tests/test_tags.py: 1 warning
mediagoblin/tests/test_timesince.py: 1 warning
mediagoblin/tests/test_tools.py: 7 warnings
mediagoblin/tests/test_util.py: 3 warnings
mediagoblin/tests/test_video.py: 1 warning
mediagoblin/tests/test_workbench.py: 5 warnings
  /nix/store/q6xrdidkxia0b6rggq20a8mf5dsmhdvv-python3.13-py-1.11.0/lib/python3.13/site-packages/py/_process/forkedfunc.py:45: DeprecationWarning: This process (pid=3404) is multi-threaded, use of fork() may lead to deadlocks in the child.
    pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
================= 2 failed, 184 passed, 191 warnings in 38.81s =================</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- mediagoblin
- mediagoblin.dist

  :white_check_mark: 1 package built:

- bower

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- mediagoblin
- mediagoblin.dist

  :white_check_mark: 1 package built:

- bower

---

Error logs: `aarch64-darwin`

mediagoblin
<pre>INFO  [alembic.runtime.migration] Running upgrade  -&gt; 52bf0ccbedc1, initial revision
INFO  [alembic.runtime.migration] Running upgrade 52bf0ccbedc1 -&gt; a98c1a320e88, Image media type initial migration
INFO  [alembic.runtime.migration] Running upgrade 52bf0ccbedc1 -&gt; 071abb33d1da, OpenID plugin initial migration
INFO  [alembic.runtime.migration] Running upgrade 52bf0ccbedc1 -&gt; 101510e3a713, #5382 Removes graveyard items from collections
INFO  [alembic.runtime.migration] Running upgrade 101510e3a713 -&gt; 8429e33fdf7, Remove the Graveyard objects from CommentNotification objects
INFO  [alembic.runtime.migration] Running upgrade 8429e33fdf7 -&gt; 4066b9f8b84a, use_comment_link_ids_notifications
INFO  [alembic.runtime.migration] Running upgrade 4066b9f8b84a -&gt; 3145accb8fe3, remove tombstone comment wrappers
INFO  [alembic.runtime.migration] Running upgrade 3145accb8fe3 -&gt; 228916769bd2, ensure Report.object_id is nullable
INFO  [alembic.runtime.migration] Running upgrade 228916769bd2 -&gt; cc3651803714, add main transcoding progress column to MediaEntry
INFO  [alembic.runtime.migration] Running upgrade 228916769bd2 -&gt; afd3d1da5e29, Subtitle plugin initial migration
=============================== warnings summary ===============================
mediagoblin/mg_globals.py:21
mediagoblin/mg_globals.py:21
mediagoblin/mg_globals.py:21
mediagoblin/mg_globals.py:21
  /nix/build/nix-build-mediagoblin-0.14.0.drv-3965-2606557070/source/mediagoblin/mg_globals.py:21: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools&lt;81.
    import pkg_resources

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
================== 2 failed, 184 passed, 4 warnings in 48.85s ==================</pre>
