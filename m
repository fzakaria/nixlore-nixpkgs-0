From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: 2.3.1 -> 2.4.0
Date: Mon, 29 Sep 2025 20:38:51 +0000
Message-ID: <444095.c3348968856@nixpkgs.nixlore.dev>
In-Reply-To: <444095@nixpkgs.nixlore.dev>
References: <444095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444095#issuecomment-3348968856
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444095`
Commit: `fde3a6e26dbed44056d463364bf27ab424ddae3c`

---
### `x86_64-linux`

  :x: 16 packages failed to build:

- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beetsPackages.alternatives
- beetsPackages.alternatives.dist
- beetsPackages.audible
- beetsPackages.audible.dist
- beetsPackages.beets-minimal
- beetsPackages.beets-minimal.dist
- beetsPackages.beets-minimal.doc
- beetsPackages.beets-minimal.man
- beetsPackages.copyartifacts
- beetsPackages.copyartifacts.dist
- beetsPackages.filetote
- beetsPackages.filetote.dist

  :white_check_mark: 13 packages built:

- beets (beetsPackages.beets, beetsPackages.beets-stable, python313Packages.beets)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist, python313Packages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc, python313Packages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man, python313Packages.beets.man)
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

beetsPackages.beets-minimal
<pre>XFAIL test/plugins/test_bpd.py::BPDDatabaseTest::test_implements_database
XFAIL test/plugins/test_bpd.py::BPDMountsTest::test_implements_mounts
XFAIL test/plugins/test_bpd.py::BPDStickerTest::test_implements_stickers
XFAIL test/plugins/test_bpd.py::BPDConnectionTest::test_tagtypes_mask
XFAIL test/plugins/test_bpd.py::BPDPartitionTest::test_implements_partitions
XFAIL test/plugins/test_bpd.py::BPDDeviceTest::test_implements_devices
XFAIL test/plugins/test_bpd.py::BPDReflectionTest::test_implements_reflection
XFAIL test/plugins/test_bpd.py::BPDPeersTest::test_implements_peers
FAILED test/plugins/test_art.py::AlbumArtOperationConfigurationTest::test_enforce_ratio - RuntimeError: image cannot be obtained without artresizer backend
FAILED test/plugins/test_art.py::AlbumArtOperationConfigurationTest::test_enforce_ratio_with_percent_margin - RuntimeError: image cannot be obtained without artresizer backend
FAILED test/plugins/test_art.py::AlbumArtOperationConfigurationTest::test_enforce_ratio_with_px_margin - RuntimeError: image cannot be obtained without artresizer backend
FAILED test/plugins/test_art.py::AlbumArtOperationConfigurationTest::test_minwidth - RuntimeError: image cannot be obtained without artresizer backend
FAILED test/plugins/test_art.py::AlbumArtPerformOperationTest::test_deinterlaced - RuntimeError: image cannot be obtained without artresizer backend
FAILED test/plugins/test_art.py::AlbumArtPerformOperationTest::test_deinterlaced_and_resized - RuntimeError: image cannot be obtained without artresizer backend
FAILED test/plugins/test_art.py::AlbumArtPerformOperationTest::test_file_not_resized - RuntimeError: image cannot be obtained without artresizer backend
FAILED test/plugins/test_art.py::AlbumArtPerformOperationTest::test_file_resized - RuntimeError: image cannot be obtained without artresizer backend
FAILED test/plugins/test_art.py::AlbumArtPerformOperationTest::test_file_resized_and_scaled - RuntimeError: image cannot be obtained without artresizer backend
FAILED test/plugins/test_art.py::AlbumArtPerformOperationTest::test_file_resized_but_not_scaled - RuntimeError: image cannot be obtained without artresizer backend
FAILED test/plugins/test_art.py::AlbumArtPerformOperationTest::test_resize - RuntimeError: image cannot be obtained without artresizer backend
= 11 failed, 1319 passed, 101 skipped, 1 deselected, 11 xfailed, 1 warning in 19.59s =</pre>
