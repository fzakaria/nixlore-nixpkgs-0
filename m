From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gst-python: fix installCheckPhase
Date: Mon, 01 Dec 2025 20:42:38 +0000
Message-ID: <466937.c3598745498@nixpkgs.nixlore.dev>
In-Reply-To: <466937@nixpkgs.nixlore.dev>
References: <466937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466937#issuecomment-3598745498
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 466937`
Commit: `195b8c74af2368dd5dca6ccab3b3d44edfe8462e`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- cavalcade
- cavalcade.dist
- mopidy-tidal (mopidyPackages.mopidy-tidal)
- mopidy-tidal.dist (mopidyPackages.mopidy-tidal.dist)

  :white_check_mark: 74 packages built:

- beets (python313Packages.beets)
- beets-minimal (python313Packages.beets-minimal)
- beets-minimal.dist (python313Packages.beets-minimal.dist)
- beets-minimal.doc (python313Packages.beets-minimal.doc)
- beets-minimal.man (python313Packages.beets-minimal.man)
- beets.dist (python313Packages.beets.dist)
- beets.doc (python313Packages.beets.doc)
- beets.man (python313Packages.beets.man)
- mediagoblin
- mediagoblin.dist
- mopidy-bandcamp (mopidyPackages.mopidy-bandcamp)
- mopidy-bandcamp.dist (mopidyPackages.mopidy-bandcamp.dist)
- mopidy-iris (mopidyPackages.mopidy-iris)
- mopidy-iris.dist (mopidyPackages.mopidy-iris.dist)
- mopidy-jellyfin (mopidyPackages.mopidy-jellyfin)
- mopidy-jellyfin.dist (mopidyPackages.mopidy-jellyfin.dist)
- mopidy-listenbrainz (mopidyPackages.mopidy-listenbrainz)
- mopidy-listenbrainz.dist (mopidyPackages.mopidy-listenbrainz.dist)
- mopidy-local (mopidyPackages.mopidy-local)
- mopidy-local.dist (mopidyPackages.mopidy-local.dist)
- mopidy-mopify (mopidyPackages.mopidy-mopify)
- mopidy-mopify.dist (mopidyPackages.mopidy-mopify.dist)
- mopidy-mpd (mopidyPackages.mopidy-mpd)
- mopidy-mpd.dist (mopidyPackages.mopidy-mpd.dist)
- mopidy-mpris (mopidyPackages.mopidy-mpris)
- mopidy-mpris.dist (mopidyPackages.mopidy-mpris.dist)
- mopidy-muse (mopidyPackages.mopidy-muse)
- mopidy-muse.dist (mopidyPackages.mopidy-muse.dist)
- mopidy-musicbox-webclient (mopidyPackages.mopidy-musicbox-webclient)
- mopidy-musicbox-webclient.dist (mopidyPackages.mopidy-musicbox-webclient.dist)
- mopidy-notify (mopidyPackages.mopidy-notify)
- mopidy-notify.dist (mopidyPackages.mopidy-notify.dist)
- mopidy-podcast (mopidyPackages.mopidy-podcast)
- mopidy-podcast.dist (mopidyPackages.mopidy-podcast.dist)
- mopidy-scrobbler (mopidyPackages.mopidy-scrobbler)
- mopidy-scrobbler.dist (mopidyPackages.mopidy-scrobbler.dist)
- mopidy-somafm (mopidyPackages.mopidy-somafm)
- mopidy-somafm.dist (mopidyPackages.mopidy-somafm.dist)
- mopidy-soundcloud (mopidyPackages.mopidy-soundcloud)
- mopidy-soundcloud.dist (mopidyPackages.mopidy-soundcloud.dist)
- mopidy-spotify (mopidyPackages.mopidy-spotify)
- mopidy-spotify.dist (mopidyPackages.mopidy-spotify.dist)
- mopidy-subidy (mopidyPackages.mopidy-subidy)
- mopidy-subidy.dist (mopidyPackages.mopidy-subidy.dist)
- mopidy-tunein (mopidyPackages.mopidy-tunein)
- mopidy-tunein.dist (mopidyPackages.mopidy-tunein.dist)
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mopidy-youtube.dist (mopidyPackages.mopidy-youtube.dist)
- mopidy-ytmusic (mopidyPackages.mopidy-ytmusic)
- mopidy-ytmusic.dist (mopidyPackages.mopidy-ytmusic.dist)
- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.beets
- python312Packages.beets-alternatives
- python312Packages.beets-alternatives.dist
- python312Packages.beets-audible
- python312Packages.beets-audible.dist
- python312Packages.beets-minimal
- python312Packages.beets-minimal.dist
- python312Packages.beets-minimal.doc
- python312Packages.beets-minimal.man
- python312Packages.beets.dist
- python312Packages.beets.doc
- python312Packages.beets.man
- python312Packages.gst-python
- python312Packages.gst-python.dev
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.beets-alternatives
- python313Packages.beets-alternatives.dist
- python313Packages.beets-audible
- python313Packages.beets-audible.dist
- python313Packages.gst-python
- python313Packages.gst-python.dev

---

Error logs: `aarch64-darwin`

mopidy-tidal
<pre>&gt;       assert tpp.as_list() == [
            Ref(name=&quot;Playlist-101&quot;, type=&quot;playlist&quot;, uri=&quot;tidal:playlist:101&quot;),
            Ref(name=&quot;Playlist-2&quot;, type=&quot;playlist&quot;, uri=&quot;tidal:playlist:2&quot;),
            Ref(name=&quot;Playlist-222&quot;, type=&quot;playlist&quot;, uri=&quot;tidal:playlist:222&quot;),
        ]
E       AssertionError: assert [Ref(name=&#x27;Pl...laylist:101&#x27;)] == [Ref(name=&#x27;Pl...laylist:222&#x27;)]
E
E         Right contains 2 more items, first extra item: Ref(name=&#x27;Playlist-2&#x27;, type=&#x27;playlist&#x27;, uri=&#x27;tidal:playlist:2&#x27;)
E         Use -v to get more diff

tests/test_playlist.py:345: AssertionError
=============================== warnings summary ===============================
../../../../../../store/l9gcfziayr3gv0lgnm5d5waid6m83y9f-mopidy-3.4.2/lib/python3.13/site-packages/mopidy/__init__.py:5
  /nix/store/l9gcfziayr3gv0lgnm5d5waid6m83y9f-mopidy-3.4.2/lib/python3.13/site-packages/mopidy/__init__.py:5: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools&lt;81.
    import pkg_resources

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_playlist.py::test_playlist_sync_downtime - AssertionError: assert [Ref(name=&#x27;Pl...laylist:101&#x27;)] == [Ref(name=&#x27;Pl...la...
======= 1 failed, 177 passed, 10 xfailed, 8 xpassed, 1 warning in 0.68s ========</pre>
