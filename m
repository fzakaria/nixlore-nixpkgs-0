From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.spotifyaio: 2.0.2 -> 2.1.0
Date: Mon, 09 Nov 2026 09:53:13 +0000
Message-ID: <585341.c6737111887@nixpkgs.nixlore.dev>
In-Reply-To: <585341@nixpkgs.nixlore.dev>
References: <585341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585341#issuecomment-6737111887
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 585341`
Commit: `75c07647876bbee40143adf06baa91610c9b040a`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.home-assistant-components.spotify

  ✅ 4 packages built:

- python314Packages.spotifyaio
- python313Packages.spotifyaio
- tests.home-assistant-components.forked_daapd
- tests.home-assistant-components.sonos

---

tests.home-assistant-components.spotify
<pre>2026-11-09 09:52:11.063 DEBUG    MainThread homeassistant.loader:loader.py:1030 Component spotify import took 0.000 seconds (loaded_executor=False)
2026-11-09 09:52:11.063 INFO     MainThread homeassistant.setup:setup.py:393 Setting up spotify
2026-11-09 09:52:11.063 DEBUG    MainThread homeassistant.loader:loader.py:1219 Importing platforms for spotify executor=[] loop=[&#x27;config_flow&#x27;] took 0.00s
2026-11-09 09:52:11.063 DEBUG    MainThread homeassistant.components.spotify.coordinator:update_coordinator.py:594 Finished fetching spotify data in 0.000 seconds (success: True)
2026-11-09 09:52:11.063 DEBUG    MainThread homeassistant.components.spotify.coordinator:update_coordinator.py:594 Finished fetching spotify_1 Devices data in 0.000 seconds (success: True)
2026-11-09 09:52:11.063 DEBUG    MainThread homeassistant.loader:loader.py:1219 Importing platforms for spotify executor=[] loop=[&lt;EntityPlatforms.MEDIA_PLAYER: &#x27;media_player&#x27;&gt;] took 0.00s
2026-11-09 09:52:11.063 INFO     SyncWorker_0 homeassistant.loader:loader.py:801 Loaded media_player from homeassistant.components.media_player
2026-11-09 09:52:11.063 DEBUG    MainThread homeassistant.loader:loader.py:1030 Component media_player import took 0.000 seconds (loaded_executor=False)
2026-11-09 09:52:11.063 INFO     MainThread homeassistant.setup:setup.py:393 Setting up media_player
2026-11-09 09:52:11.063 DEBUG    MainThread homeassistant.loader:loader.py:1219 Importing platforms for media_player executor=[] loop=[&#x27;condition&#x27;, &#x27;trigger&#x27;] took 0.00s
2026-11-09 09:52:11.063 INFO     MainThread homeassistant.components.media_player:entity_platform.py:484 Setting up spotify.media_player
2026-11-09 09:52:11.063 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new media_player.spotify entity: media_player.spotify_spotify_1
2026-11-09 09:52:11.063 DEBUG    MainThread tests.common:common.py:1550 Writing data to auth: {&#x27;version&#x27;: 1, &#x27;minor_version&#x27;: 1, &#x27;key&#x27;: &#x27;auth&#x27;, &#x27;data_func&#x27;: &lt;bound method AuthStore._data_to_save of &lt;homeassistant.auth.auth_store.AuthStore object at 0x7fffd7e38c50&gt;&gt;}
2026-11-09 09:52:11.063 DEBUG    MainThread tests.common:common.py:1550 Writing data to application_credentials: {&#x27;version&#x27;: 1, &#x27;minor_version&#x27;: 1, &#x27;key&#x27;: &#x27;application_credentials&#x27;, &#x27;data_func&#x27;: &lt;bound method DictStorageCollection._data_to_save of &lt;homeassistant.components.application_credentials.ApplicationCredentialsStorageCollection object at 0x7fffd7f316a0&gt;&gt;}
--------------------------- snapshot report summary ----------------------------
21 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/spotify/test_media_player.py::test_playlist_item_schema_error_does_not_block_setup[tracks] - AssertionError: assert &#x27;media_playlist&#x27; not in {&lt;MediaPlayerEntityCapabilit...
FAILED tests/components/spotify/test_media_player.py::test_playlist_item_schema_error_does_not_block_setup[items] - AssertionError: assert &#x27;media_playlist&#x27; not in {&lt;MediaPlayerEntityCapabilit...
========================= 2 failed, 80 passed in 6.48s =========================</pre>
