From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libtorrent-rasterbar: 2_0_x -> 2_1_x
Date: Tue, 03 Nov 2026 14:12:14 +0000
Message-ID: <560248.c6606057798@nixpkgs.nixlore.dev>
In-Reply-To: <560248@nixpkgs.nixlore.dev>
References: <560248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560248#issuecomment-6606057798
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560248 --checkout commit`
Commit: `95916455e0fb70e8ba25eeeeabe6d9ebc23d17b1`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tribler

  ✅ 11 packages built:

- btfs
- libtorrent-rasterbar (libtorrent-rasterbar-2_1_x)
- libtorrent-rasterbar-2_0_x
- python313Packages.libtorrent-rasterbar
- deluged
- deluge (deluge-gtk, deluge-2_x)
- qbittorrent-enhanced
- qbittorrent
- qbittorrent-nox
- qbittorrent-enhanced-nox
- vlc-bittorrent

---

tribler
<pre>FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_download_manager.py::TestDownloadManager::test_update_trackers - AttributeError: type object &#x27;category_t&#x27; has no attribute &#x27;debug_notificati...
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_download_manager.py::TestDownloadManager::test_update_trackers_list - AttributeError: type object &#x27;category_t&#x27; has no attribute &#x27;debug_notificati...
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_download_manager.py::TestDownloadManager::test_update_trackers_list_append - AttributeError: type object &#x27;category_t&#x27; has no attribute &#x27;debug_notificati...
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_download_state.py::TestDownloadState::test_get_files_completion - AttributeError: &#x27;torrent_info&#x27; object has no attribute &#x27;file_at&#x27;
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_download_state.py::TestDownloadState::test_get_files_completion_zero_length_file - AttributeError: &#x27;torrent_info&#x27; object has no attribute &#x27;file_at&#x27;
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_download_state.py::TestDownloadState::test_initialize_with_status - AttributeError: &#x27;torrent_status&#x27; object has no attribute &#x27;error&#x27;. Did you m...
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_stream.py::TestStream::test_bytes_to_pieces - AttributeError: &#x27;torrent_info&#x27; object has no attribute &#x27;file_at&#x27;
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_stream.py::TestStream::test_enable - AttributeError: &#x27;torrent_info&#x27; object has no attribute &#x27;file_at&#x27;
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_stream.py::TestStream::test_enable_buffer - AttributeError: &#x27;torrent_info&#x27; object has no attribute &#x27;file_at&#x27;
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_stream.py::TestStream::test_enable_have_pieces - AttributeError: &#x27;torrent_info&#x27; object has no attribute &#x27;file_at&#x27;
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_stream.py::TestStream::test_enable_header_footer - AttributeError: &#x27;torrent_info&#x27; object has no attribute &#x27;file_at&#x27;
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_stream.py::TestStream::test_enable_no_buffering - AttributeError: &#x27;torrent_info&#x27; object has no attribute &#x27;file_at&#x27;
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_stream.py::TestStream::test_reset_priorities_default - AttributeError: &#x27;torrent_info&#x27; object has no attribute &#x27;file_at&#x27;
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_stream.py::TestStream::test_reset_priorities_given - AttributeError: &#x27;torrent_info&#x27; object has no attribute &#x27;file_at&#x27;
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_stream.py::TestStream::test_reset_priorities_prio - AttributeError: &#x27;torrent_info&#x27; object has no attribute &#x27;file_at&#x27;
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_stream.py::TestStream::test_update_priorities_all_missing - AttributeError: &#x27;torrent_info&#x27; object has no attribute &#x27;file_at&#x27;
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_stream.py::TestStream::test_update_priorities_offset_buffer - AttributeError: &#x27;torrent_info&#x27; object has no attribute &#x27;file_at&#x27;
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_stream.py::TestStream::test_update_priorities_single_missing - AttributeError: &#x27;torrent_info&#x27; object has no attribute &#x27;file_at&#x27;
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_stream.py::TestStream::test_update_priorities_sparse - AttributeError: &#x27;torrent_info&#x27; object has no attribute &#x27;file_at&#x27;
==== 88 failed, 421 passed, 1 skipped, 6 deselected, 5288 warnings in 9.01s ====</pre>
