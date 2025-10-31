From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-auth-oauthlib: 1.2.2 -> 1.2.3
Date: Fri, 31 Oct 2025 18:37:16 +0000
Message-ID: <457321.c3474390545@nixpkgs.nixlore.dev>
In-Reply-To: <457321@nixpkgs.nixlore.dev>
References: <457321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457321#issuecomment-3474390545
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 457321`
Commit: `bac0ad4b1824287e0346dc2d2b84d9937af6d595`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- gphotos-sync
- gphotos-sync.dist

  :white_check_mark: 80 packages built:

- beancount_2 (python313Packages.beancount_2)
- beancount_2.dist (python313Packages.beancount_2.dist)
- browsr
- browsr.dist
- calibre-web
- calibre-web.dist
- dvc-with-remotes
- dvc-with-remotes.dist
- gam
- gam.dist
- gcalcli
- gcalcli.dist
- git-annex-remote-googledrive
- git-annex-remote-googledrive.dist
- gyb
- home-assistant-component-tests.google_sheets
- home-assistant-component-tests.nest
- lieer
- lieer.dist
- open-webui
- open-webui.dist
- parsedmarc
- parsedmarc.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- python312Packages.bash-kernel
- python312Packages.bash-kernel.dist
- python312Packages.beancount_2
- python312Packages.beancount_2.dist
- python312Packages.drivelib
- python312Packages.drivelib.dist
- python312Packages.dvc-gs
- python312Packages.dvc-gs.dist
- python312Packages.gcsa
- python312Packages.gcsa.dist
- python312Packages.gcsfs
- python312Packages.gcsfs.dist
- python312Packages.google-auth-oauthlib
- python312Packages.google-auth-oauthlib.dist
- python312Packages.google-nest-sdm
- python312Packages.google-nest-sdm.dist
- python312Packages.gspread
- python312Packages.gspread.dist
- python312Packages.oauthenticator
- python312Packages.oauthenticator.dist
- python312Packages.papermill
- python312Packages.papermill.dist
- python312Packages.pins
- python312Packages.pins.dist
- python312Packages.pydata-google-auth
- python312Packages.pydata-google-auth.dist
- python313Packages.bash-kernel
- python313Packages.bash-kernel.dist
- python313Packages.drivelib
- python313Packages.drivelib.dist
- python313Packages.dvc-gs
- python313Packages.dvc-gs.dist
- python313Packages.gcsa
- python313Packages.gcsa.dist
- python313Packages.gcsfs
- python313Packages.gcsfs.dist
- python313Packages.google-auth-oauthlib
- python313Packages.google-auth-oauthlib.dist
- python313Packages.google-nest-sdm
- python313Packages.google-nest-sdm.dist
- python313Packages.gspread
- python313Packages.gspread.dist
- python313Packages.oauthenticator
- python313Packages.oauthenticator.dist
- python313Packages.papermill
- python313Packages.papermill.dist
- python313Packages.pins
- python313Packages.pins.dist
- python313Packages.pydata-google-auth
- python313Packages.pydata-google-auth.dist
- s3ql
- s3ql.dist
- xeus-cling

---

Error logs: `x86_64-linux`

gphotos-sync
<pre>    | pytest.PytestUnraisableExceptionWarning: Exception ignored in: &lt;sqlite3.Connection object at 0x7ffff4c1fd30&gt;
    | Enable tracemalloc to get traceback where the object was allocated.
    | See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    +---------------- 4 ----------------
    | Traceback (most recent call last):
    |   File &quot;/nix/store/mkwsb9vjm5h3r1i51y81yq28acrd5gvx-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/unraisableexception.py&quot;, line 33, in gc_collect_harder
    |     gc.collect()
    |     ~~~~~~~~~~^^
    | ResourceWarning: unclosed database in &lt;sqlite3.Connection object at 0x7ffff4c1ff10&gt;
    |
    | The above exception was the direct cause of the following exception:
    |
    | Traceback (most recent call last):
    |   File &quot;/nix/store/mkwsb9vjm5h3r1i51y81yq28acrd5gvx-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/unraisableexception.py&quot;, line 67, in collect_unraisable
    |     warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
    |     ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    | pytest.PytestUnraisableExceptionWarning: Exception ignored in: &lt;sqlite3.Connection object at 0x7ffff4c1ff10&gt;
    | Enable tracemalloc to get traceback where the object was allocated.
    | See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    +------------------------------------</pre>
