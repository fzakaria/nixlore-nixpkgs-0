From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] beetsPackages.alternatives: 0.13.3 -> 0.13.4
Date: Tue, 23 Sep 2025 11:50:32 +0000
Message-ID: <445208.c3323673251@nixpkgs.nixlore.dev>
In-Reply-To: <445208@nixpkgs.nixlore.dev>
References: <445208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445208#issuecomment-3323673251
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445208`
Commit: `86a429ada70c954ab202d4e3a8013965cd7648f5`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beetsPackages.copyartifacts
- beetsPackages.copyartifacts.dist
- beetsPackages.filetote
- beetsPackages.filetote.dist

  :white_check_mark: 21 packages built:

- beets (beetsPackages.beets, beetsPackages.beets-stable, python313Packages.beets)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist, python313Packages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc, python313Packages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man, python313Packages.beets.man)
- beetsPackages.alternatives
- beetsPackages.alternatives.dist
- beetsPackages.audible
- beetsPackages.audible.dist
- beetsPackages.beets-minimal
- beetsPackages.beets-minimal.dist
- beetsPackages.beets-minimal.doc
- beetsPackages.beets-minimal.man
- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.beets
- python312Packages.beets.dist
- python312Packages.beets.doc
- python312Packages.beets.man
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- supergee

---

Error logs: `x86_64-linux`

beets-unstable
<pre>play								play
playlist							playlist
plexupdate							plexupdate
random								random
replace							      &lt;
replaygain							replaygain
rewrite								rewrite
scrub								scrub
smartplaylist							smartplaylist
sonosupdate							sonosupdate
spotify								spotify
subsonicplaylist						subsonicplaylist
subsonicupdate							subsonicupdate
substitute							substitute
the								the
thumbnails							thumbnails
types								types
unimported							unimported
web								web
zero								zero</pre>

beetsPackages.copyartifacts
<pre>    from beets.library import DefaultTemplateFunctions
E   ImportError: cannot import name &#x27;DefaultTemplateFunctions&#x27; from &#x27;beets.library&#x27; (/nix/store/7dgmyp3li454ps7jm3hly8m64m3gvwxq-beets-2.4.0/lib/python3.13/site-packages/beets/library/__init__.py)
=============================== warnings summary ===============================
../../nix/store/gnk1d1a4lk06r1qyacm38dam96jndh0z-python3.13-confuse-1.7.0/lib/python3.13/site-packages/confuse/util.py:126
  /nix/store/gnk1d1a4lk06r1qyacm38dam96jndh0z-python3.13-confuse-1.7.0/lib/python3.13/site-packages/confuse/util.py:126: DeprecationWarning: &#x27;pkgutil.get_loader&#x27; is deprecated and slated for removal in Python 3.14; use importlib.util.find_spec() instead
    loader = pkgutil.get_loader(name)

tests/helper.py:13
  /build/source/tests/helper.py:13: UserWarning: beets.mediafile is deprecated; use mediafile instead
    from beets import mediafile

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_filename.py
ERROR tests/test_flatdirectory.py
ERROR tests/test_nesteddirectory.py
ERROR tests/test_printignored.py
ERROR tests/test_reimport.py
!!!!!!!!!!!!!!!!!!! Interrupted: 5 errors during collection !!!!!!!!!!!!!!!!!!!!
======================== 2 warnings, 5 errors in 0.38s =========================</pre>

beetsPackages.filetote
<pre>=========================== short test summary info ============================
ERROR tests/test_audible_m4b_files.py
ERROR tests/test_exclude.py
ERROR tests/test_filename.py
ERROR tests/test_filesize_fixes.py
ERROR tests/test_flatdirectory.py
ERROR tests/test_manipulate_files.py
ERROR tests/test_music_files.py
ERROR tests/test_nesteddirectory.py
ERROR tests/test_pairing.py
ERROR tests/test_patterns.py
ERROR tests/test_printignored.py
ERROR tests/test_reimport.py
ERROR tests/test_rename.py
ERROR tests/test_rename_filetote_fields.py
ERROR tests/test_rename_inline_plugin.py
ERROR tests/test_rename_item_fields.py
ERROR tests/test_rename_paths.py
!!!!!!!!!!!!!!!!!!! Interrupted: 17 errors during collection !!!!!!!!!!!!!!!!!!!
============================== 17 errors in 0.84s ==============================</pre>
