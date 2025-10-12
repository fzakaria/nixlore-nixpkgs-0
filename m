From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gst-python: fix compilation when `doInstallCheck=false`
Date: Sun, 12 Oct 2025 08:59:16 +0000
Message-ID: <451261.c3394082841@nixpkgs.nixlore.dev>
In-Reply-To: <451261@nixpkgs.nixlore.dev>
References: <451261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451261#issuecomment-3394082841
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 451261`
Commit: `a67f93993ee1ffb5b657ae7b26e0dcb047e9df1b`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- beetsPackages.copyartifacts
- beetsPackages.copyartifacts.dist
- beetsPackages.filetote
- beetsPackages.filetote.dist
- gscrabble
- gscrabble.dist

  :x: 3 packages failed to build:

- gtg
- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 105 packages built:

- alpaca
- beets (python313Packages.beets)
- beets.dist (python313Packages.beets.dist)
- beets.doc (python313Packages.beets.doc)
- beets.man (python313Packages.beets.man)
- beetsPackages.alternatives
- beetsPackages.alternatives.dist
- beetsPackages.audible
- beetsPackages.audible.dist
- beetsPackages.beets-minimal
- beetsPackages.beets-minimal.dist
- beetsPackages.beets-minimal.doc
- beetsPackages.beets-minimal.man
- cavalcade
- cavalcade.dist
- cobang
- cosmic-greeter
- exaile
- mediagoblin
- mediagoblin.dist
- mopidy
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
- mopidy-moped
- mopidy-moped.dist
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
- mopidy.dist
- nixpkgs-manual
- nwg-displays
- nwg-displays.dist
- orca
- pantheon.elementary-session-settings
- pitivi
- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.beets
- python312Packages.beets.dist
- python312Packages.beets.doc
- python312Packages.beets.man
- python312Packages.gst-python
- python312Packages.gst-python.dev
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.gst-python
- python313Packages.gst-python.dev
- quodlibet
- quodlibet-full
- quodlibet-full.dist
- quodlibet-full.doc
- quodlibet-without-gst-plugins
- quodlibet-without-gst-plugins.dist
- quodlibet-without-gst-plugins.doc
- quodlibet-xine
- quodlibet-xine-full
- quodlibet-xine-full.dist
- quodlibet-xine-full.doc
- quodlibet-xine.dist
- quodlibet-xine.doc
- quodlibet.dist
- quodlibet.doc
- soundconverter
- soundconverter.dist
- supergee
- x11docker
- xpra
- xpra.dist

---

Error logs: `x86_64-linux`

gtg
<pre>  to either always raise an exception or to use a different default year (TBD).
  To avoid trouble, add a specific year to the input &amp; format.
  See https://github.com/python/cpython/issues/70647.
    result = datetime.strptime(string, fmt).date()

tests/core/test_quickadd.py: 13 warnings
tests/core/test_search_filter.py: 2 warnings
tests/core/test_search_query.py: 32 warnings
tests/tools/test_dates.py: 46 warnings
  /build/source/GTG/core/dates.py:373: DeprecationWarning: Parsing dates involving a day of month without a year specified is ambiguious
  and fails to parse leap day. The default behavior will change in Python 3.15
  to either always raise an exception or to use a different default year (TBD).
  To avoid trouble, add a specific year to the input &amp; format.
  See https://github.com/python/cpython/issues/70647.
    result = datetime.strptime(string, fmt).date()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED ../tests/tools/test_interruptible.py::TestInterruptibleDecorator::test_interruptible_decorator - AssertionError: True is not false
================= 1 failed, 122 passed, 101 warnings in 7.23s ==================</pre>

xpraWithNvenc
<pre>
/nix/store/0zv32kh0zb4s1v4ld6mc99vmzydj9nm9-glibc-2.40-66-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous &quot;fgets&quot; (declared at line 654 of /nix/store/0zv32kh0zb4s1v4ld6mc99vmzydj9nm9-glibc-2.40-66-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s, int __n,
  ^

/nix/store/0zv32kh0zb4s1v4ld6mc99vmzydj9nm9-glibc-2.40-66-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous &quot;fread&quot; (declared at line 728 of /nix/store/0zv32kh0zb4s1v4ld6mc99vmzydj9nm9-glibc-2.40-66-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __ptr,
  ^

/nix/store/0zv32kh0zb4s1v4ld6mc99vmzydj9nm9-glibc-2.40-66-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous &quot;fgets_unlocked&quot; (declared at line 677 of /nix/store/0zv32kh0zb4s1v4ld6mc99vmzydj9nm9-glibc-2.40-66-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s,
  ^

/nix/store/0zv32kh0zb4s1v4ld6mc99vmzydj9nm9-glibc-2.40-66-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous &quot;fread_unlocked&quot; (declared at line 756 of /nix/store/0zv32kh0zb4s1v4ld6mc99vmzydj9nm9-glibc-2.40-66-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/BGRX_to_RGB.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>
