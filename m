From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Python.gst-python: fixes, gst_all_1.gst-plugins-rs: disable broken test on Darwin
Date: Fri, 03 Oct 2025 23:17:26 +0000
Message-ID: <448371.c3367510052@nixpkgs.nixlore.dev>
In-Reply-To: <448371@nixpkgs.nixlore.dev>
References: <448371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448371#issuecomment-3367510052
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 448371`
Commit: `ea9de94bcf82e11dd5523beb15ac7a64e9794fe9`

---
### `aarch64-darwin`

  :x: 21 packages failed to build:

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
- footage
- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.beets
- python312Packages.beets.dist
- python312Packages.beets.doc
- python312Packages.beets.man
- python313Packages.beetcamp
- python313Packages.beetcamp.dist

  :white_check_mark: 54 packages built:

- cavalcade
- cavalcade.dist
- gst_all_1.gst-plugins-rs
- gst_all_1.gst-plugins-rs.dev
- mediagoblin
- mediagoblin.dist
- mopidy-bandcamp
- mopidy-bandcamp.dist
- mopidy-iris
- mopidy-iris.dist
- mopidy-jellyfin
- mopidy-jellyfin.dist
- mopidy-listenbrainz
- mopidy-listenbrainz.dist
- mopidy-local
- mopidy-local.dist
- mopidy-mopify
- mopidy-mopify.dist
- mopidy-mpd
- mopidy-mpd.dist
- mopidy-mpris
- mopidy-mpris.dist
- mopidy-muse
- mopidy-muse.dist
- mopidy-musicbox-webclient
- mopidy-musicbox-webclient.dist
- mopidy-notify
- mopidy-notify.dist
- mopidy-podcast
- mopidy-podcast.dist
- mopidy-scrobbler
- mopidy-scrobbler.dist
- mopidy-somafm
- mopidy-somafm.dist
- mopidy-soundcloud
- mopidy-soundcloud.dist
- mopidy-spotify
- mopidy-spotify.dist
- mopidy-subidy
- mopidy-subidy.dist
- mopidy-tidal
- mopidy-tidal.dist
- mopidy-tunein
- mopidy-tunein.dist
- mopidy-youtube
- mopidy-youtube.dist
- mopidy-ytmusic
- mopidy-ytmusic.dist
- muzika
- python312Packages.gst-python
- python312Packages.gst-python.dev
- python313Packages.gst-python
- python313Packages.gst-python.dev
- showtime

---

Error logs: `aarch64-darwin`

beets
<pre>checking for references to /nix/var/nix/builds/nix-build-beets-2.4.0.drv-2/b/ in /nix/store/1zflc1j7gakmb8r7c58cyhavzhhh38cs-beets-2.4.0-dist...
patching script interpreter paths in /nix/store/1zflc1j7gakmb8r7c58cyhavzhhh38cs-beets-2.4.0-dist
Rewriting #!/nix/store/i8r431v9g2hwh9g0kkp2lrgd426szgnq-python3-3.13.7/bin/python3.13 to #!/nix/store/i8r431v9g2hwh9g0kkp2lrgd426szgnq-python3-3.13.7
wrapping `/nix/store/2x6yf7vgcr3liph10kd93gixih1swsmc-beets-2.4.0/bin/beet&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
Disabled tests path glob &quot;test/plugins/test_player.py&quot; does not match any paths. Aborting</pre>

beetsPackages.beets-minimal
<pre>checking for references to /nix/var/nix/builds/nix-build-beets-2.4.0.drv-0/b/ in /nix/store/wwaqc92riildn8b3k7kg0h32y2cgfc8y-beets-2.4.0-dist...
patching script interpreter paths in /nix/store/wwaqc92riildn8b3k7kg0h32y2cgfc8y-beets-2.4.0-dist
Rewriting #!/nix/store/i8r431v9g2hwh9g0kkp2lrgd426szgnq-python3-3.13.7/bin/python3.13 to #!/nix/store/i8r431v9g2hwh9g0kkp2lrgd426szgnq-python3-3.13.7
wrapping `/nix/store/2njlx5jsk9nqa9nigj30dc43wlzbhm0s-beets-2.4.0/bin/beet&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
Disabled tests path glob &quot;test/plugins/test_player.py&quot; does not match any paths. Aborting</pre>

footage
<pre>  make[5]: *** Waiting for unfinished jobs....
  /nix/var/nix/builds/nix-build-footage-1.3.2.drv-0/b/tbef2-0/gettext/libtextstyle/lib/tputs.c:29:28: warning: unused parameter &#x27;affcnt&#x27; [-Wunused-parameter]
     29 | tputs (const char *cp, int affcnt, int (*outcharfun) (int))
        |                            ^
  1 warning generated.
  make[4]: *** [Makefile:2157: all] Error 2
  make[3]: *** [Makefile:1786: all-recursive] Error 1
  make[2]: *** [Makefile:1714: all] Error 2
  make[1]: *** [Makefile:403: all-recursive] Error 1
  make: *** [Makefile:359: all] Error 2

  thread &#x27;main&#x27; panicked at /nix/var/nix/builds/nix-build-footage-1.3.2.drv-0/b/footage-1.3.2-vendor/gettext-sys-0.21.3/build.rs:300:5:

  command did not execute successfully, got: exit status: 2

  build script failed, must exit now
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
FAILED: [code=101] src/footage
/nix/store/wbs75n9ffs3ac1pmn4fc7wqs0m9r1z3c-coreutils-9.7/bin/env CARGO_HOME=/nix/var/nix/builds/nix-build-footage-1.3.2.drv-0/b/source/build/cargo-home /nix/store/gzv6psv17kv7x9s01w8jhi0h2cg6z15p-cargo-1.89.0/bin/cargo build --manifest-path /nix/var/nix/builds/nix-build-footage-1.3.2.drv-0/b/source/Cargo.toml --target-dir /nix/var/nix/builds/nix-build-footage-1.3.2.drv-0/b/source/build/src --release &amp;&amp; cp src/release/footage src/footage
ninja: build stopped: subcommand failed.</pre>

python312Packages.beets
<pre>checking for references to /nix/var/nix/builds/nix-build-beets-2.4.0.drv-1/b/ in /nix/store/3v9rsahmygzzwg33gvg68xgmawxg160f-beets-2.4.0-dist...
patching script interpreter paths in /nix/store/3v9rsahmygzzwg33gvg68xgmawxg160f-beets-2.4.0-dist
Rewriting #!/nix/store/y6hx9cmhnnypdwqy8i5knrzk9lx88mwv-python3-3.12.11/bin/python3.12 to #!/nix/store/y6hx9cmhnnypdwqy8i5knrzk9lx88mwv-python3-3.12.11
wrapping `/nix/store/z29hadvv936ywbk9bra5virgb8k5bxhy-beets-2.4.0/bin/beet&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
Disabled tests path glob &quot;test/plugins/test_player.py&quot; does not match any paths. Aborting</pre>

---

## Notes

`beets` failures are expected and are addressed in #448344
