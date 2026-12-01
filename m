From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-rs: Include nasm only when targeting x86 arch
Date: Tue, 01 Dec 2026 05:28:43 +0000
Message-ID: <595194.c7301811658@nixpkgs.nixlore.dev>
In-Reply-To: <595194@nixpkgs.nixlore.dev>
References: <595194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595194#issuecomment-7301811658
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 595194`
Commit: `1d68891abd0b123a9359d90aabd0d2ce249de736`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- mopidy-spotify (mopidyPackages.mopidy-spotify)

  ✅ 37 packages built:

- authenticator
- mopidy-bandcamp (mopidyPackages.mopidy-bandcamp)
- mopidy-iris (mopidyPackages.mopidy-iris)
- mopidy-jellyfin (mopidyPackages.mopidy-jellyfin)
- mopidy-listenbrainz (mopidyPackages.mopidy-listenbrainz)
- mopidy-local (mopidyPackages.mopidy-local)
- mopidy-mopify (mopidyPackages.mopidy-mopify)
- mopidy-mpd (mopidyPackages.mopidy-mpd)
- mopidy-mpris (mopidyPackages.mopidy-mpris)
- mopidy-muse (mopidyPackages.mopidy-muse)
- mopidy-musicbox-webclient (mopidyPackages.mopidy-musicbox-webclient)
- mopidy-notify (mopidyPackages.mopidy-notify)
- mopidy-podcast (mopidyPackages.mopidy-podcast)
- mopidy-somafm (mopidyPackages.mopidy-somafm)
- mopidy-soundcloud (mopidyPackages.mopidy-soundcloud)
- mopidy-subidy (mopidyPackages.mopidy-subidy)
- mopidy-tidal (mopidyPackages.mopidy-tidal)
- mopidy-tunein (mopidyPackages.mopidy-tunein)
- mopidy-ytmusic (mopidyPackages.mopidy-ytmusic)
- gst_all_1.gst-plugins-rs
- gnome-decoder
- mopidy-scrobbler (mopidyPackages.mopidy-scrobbler)
- pantheon.elementary-camera
- pantheon.elementary-videos
- recordbox
- daikhan
- footage
- snapshot
- warp
- gelly
- strawberry
- showtime
- cobang
- fractal
- dorion
- gnome-contacts
- mopidy-youtube (mopidyPackages.mopidy-youtube)

---

mopidy-spotify
<pre>    return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/9fkgiyhry8cx0qb9z79z90z3l04hdy1a-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124: in pytest_generate_tests
    metafunc.parametrize(*marker.args, **marker.kwargs, _param_mark=marker)
/nix/store/9fkgiyhry8cx0qb9z79z90z3l04hdy1a-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:1316: in parametrize
    argnames, parametersets = ParameterSet._for_parametrize(
/nix/store/9fkgiyhry8cx0qb9z79z90z3l04hdy1a-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/mark/structures.py:217: in _for_parametrize
    if len(param.values) != len(argnames):
       ^^^^^^^^^^^^^^^^^
E   TypeError: object of type &#x27;bool&#x27; has no len()
=============================== warnings summary ===============================
../../nix/store/j14ddsfsnbyrs3gakaqnfv8q6zkyljii-mopidy-3.4.2/lib/python3.14/site-packages/mopidy/__init__.py:5
  /nix/store/j14ddsfsnbyrs3gakaqnfv8q6zkyljii-mopidy-3.4.2/lib/python3.14/site-packages/mopidy/__init__.py:5: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools&lt;81.
    import pkg_resources

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_web.py::TestSpotifyOAuthClient - TypeError: object of type &#x27;bool&#x27; has no len()
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 1 error in 0.94s ==========================</pre>
