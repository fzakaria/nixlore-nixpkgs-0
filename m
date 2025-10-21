From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init dependencies
Date: Tue, 21 Oct 2025 18:08:10 +0000
Message-ID: <453976.c3428486919@nixpkgs.nixlore.dev>
In-Reply-To: <453976@nixpkgs.nixlore.dev>
References: <453976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453976#issuecomment-3428486919
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 453976`
Commit: `dded01d2d10c47ecfebdf94f55f29176902c999b`

---
### `x86_64-linux`

  :white_check_mark: 32 packages built:

- python312Packages.django-cache-memoize
- python312Packages.django-cache-memoize.dist
- python312Packages.lb-matching-tools
- python312Packages.lb-matching-tools.dist
- python312Packages.liblistenbrainz
- python312Packages.liblistenbrainz.dist
- python312Packages.pluralizer
- python312Packages.pluralizer.dist
- python312Packages.python-ffmpeg
- python312Packages.python-ffmpeg.dist
- python312Packages.requests-http-message-signatures
- python312Packages.requests-http-message-signatures.dist
- python312Packages.troi
- python312Packages.troi.dist
- python312Packages.typesense
- python312Packages.typesense.dist
- python313Packages.django-cache-memoize
- python313Packages.django-cache-memoize.dist
- python313Packages.lb-matching-tools
- python313Packages.lb-matching-tools.dist
- python313Packages.liblistenbrainz
- python313Packages.liblistenbrainz.dist
- python313Packages.pluralizer
- python313Packages.pluralizer.dist
- python313Packages.python-ffmpeg
- python313Packages.python-ffmpeg.dist
- python313Packages.requests-http-message-signatures
- python313Packages.requests-http-message-signatures.dist
- python313Packages.troi
- python313Packages.troi.dist
- python313Packages.typesense
- python313Packages.typesense.dist

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- python312Packages.python-ffmpeg
- python312Packages.python-ffmpeg.dist
- python312Packages.typesense
- python312Packages.typesense.dist
- python313Packages.python-ffmpeg
- python313Packages.python-ffmpeg.dist
- python313Packages.typesense
- python313Packages.typesense.dist

  :white_check_mark: 24 packages built:

- python312Packages.django-cache-memoize
- python312Packages.django-cache-memoize.dist
- python312Packages.lb-matching-tools
- python312Packages.lb-matching-tools.dist
- python312Packages.liblistenbrainz
- python312Packages.liblistenbrainz.dist
- python312Packages.pluralizer
- python312Packages.pluralizer.dist
- python312Packages.requests-http-message-signatures
- python312Packages.requests-http-message-signatures.dist
- python312Packages.troi
- python312Packages.troi.dist
- python313Packages.django-cache-memoize
- python313Packages.django-cache-memoize.dist
- python313Packages.lb-matching-tools
- python313Packages.lb-matching-tools.dist
- python313Packages.liblistenbrainz
- python313Packages.liblistenbrainz.dist
- python313Packages.pluralizer
- python313Packages.pluralizer.dist
- python313Packages.requests-http-message-signatures
- python313Packages.requests-http-message-signatures.dist
- python313Packages.troi
- python313Packages.troi.dist

---

Error logs: `aarch64-darwin`

python312Packages.python-ffmpeg
<pre>        target_path = tmp_path / &quot;pier-39.mp4&quot;

        ffmpeg = (
            FFmpeg()
            .input(str(source_path))
            .output(
                str(target_path),
                codec=&quot;copy&quot;,
            )
        )

&gt;       with pytest.raises(subprocess.TimeoutExpired):
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       Failed: DID NOT RAISE &lt;class &#x27;subprocess.TimeoutExpired&#x27;&gt;

tests/test_timeout.py:25: Failed
=========================== short test summary info ============================
FAILED tests/test_asyncio_timeout.py::test_asyncio_timeout - Failed: DID NOT RAISE &lt;class &#x27;TimeoutError&#x27;&gt;
FAILED tests/test_timeout.py::test_transcoding - Failed: DID NOT RAISE &lt;class &#x27;subprocess.TimeoutExpired&#x27;&gt;
========================= 2 failed, 21 passed in 7.13s =========================</pre>

python312Packages.typesense
<pre>I20251021 18:05:48.558076 11723566 typesense_server_utils.cpp:432] Thread pool size: 80
E20251021 18:05:48.558128 11723602 default_variables.cpp:232] Fail to read memory state
I20251021 18:05:48.559222 11723566 store.cpp:39] Initializing DB by opening state dir: /nix/var/nix/builds/nix-11609-4269914723/tmp.yB8w3JUvFv/db
sh: sysctl: command not found
E20251021 18:05:48.560561 11723602 default_variables.cpp:294] Fail to read loadavg
I20251021 18:05:48.623807 11723566 store.cpp:39] Initializing DB by opening state dir: /nix/var/nix/builds/nix-11609-4269914723/tmp.yB8w3JUvFv/meta
I20251021 18:05:48.671134 11723566 ratelimit_manager.cpp:546] Loaded 0 rate limit rules.
I20251021 18:05:48.671169 11723566 ratelimit_manager.cpp:547] Loaded 0 rate limit bans.
I20251021 18:05:48.671272 11723566 typesense_server_utils.cpp:536] Loaded 0 natural language search model(s).
I20251021 18:05:48.671303 11723566 typesense_server_utils.cpp:608] Starting API service...
I20251021 18:05:48.671401 11723920 typesense_server_utils.cpp:261] Since no --nodes argument is provided, starting a single node Typesense cluster.
I20251021 18:05:48.671407 11723921 batched_indexer.cpp:196] Starting batch indexer with 80 threads.
I20251021 18:05:48.671437 11723923 typesense_server_utils.cpp:551] Conversation garbage collector thread started.
W20251021 18:05:48.671485 11723920 typesense_server_utils.cpp:248] Found no matching interfaces, using loopback address as internal IP.
E20251021 18:05:48.671495 11723566 http_server.cpp:177] Failed to listen on 0.0.0.0:8108 - Operation not permitted
I20251021 18:05:48.671546 11723566 typesense_server_utils.cpp:615] Typesense API service has quit.
I20251021 18:05:48.672022 11723921 batched_indexer.cpp:201] BatchedIndexer skip_index: -9999
I20251021 18:05:48.672361 11724005 batched_indexer.cpp:353] Starting reference sequence thread.
E20251021 18:05:48.675243 11723920 server.cpp:1068] Fail to listen 127.0.0.1:8107
E20251021 18:05:48.675271 11723920 typesense_server_utils.cpp:297] Failed to start peering service</pre>

python313Packages.python-ffmpeg
<pre>        target_path = tmp_path / &quot;pier-39.mp4&quot;

        ffmpeg = (
            FFmpeg()
            .input(str(source_path))
            .output(
                str(target_path),
                codec=&quot;copy&quot;,
            )
        )

&gt;       with pytest.raises(subprocess.TimeoutExpired):
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       Failed: DID NOT RAISE &lt;class &#x27;subprocess.TimeoutExpired&#x27;&gt;

tests/test_timeout.py:25: Failed
=========================== short test summary info ============================
FAILED tests/test_asyncio_timeout.py::test_asyncio_timeout - Failed: DID NOT RAISE &lt;class &#x27;TimeoutError&#x27;&gt;
FAILED tests/test_timeout.py::test_transcoding - Failed: DID NOT RAISE &lt;class &#x27;subprocess.TimeoutExpired&#x27;&gt;
========================= 2 failed, 21 passed in 1.92s =========================</pre>

python313Packages.typesense
<pre>I20251021 18:06:46.115497 11733334 store.cpp:39] Initializing DB by opening state dir: /nix/var/nix/builds/nix-13762-2728393549/tmp.ZwWYDPoijt/db
sh: ps: command not found
E20251021 18:06:46.121145 11733375 default_variables.cpp:232] Fail to read memory state
sh: sysctl: command not found
E20251021 18:06:46.123239 11733375 default_variables.cpp:294] Fail to read loadavg
I20251021 18:06:46.163188 11733334 store.cpp:39] Initializing DB by opening state dir: /nix/var/nix/builds/nix-13762-2728393549/tmp.ZwWYDPoijt/meta
I20251021 18:06:46.210369 11733334 ratelimit_manager.cpp:546] Loaded 0 rate limit rules.
I20251021 18:06:46.210403 11733334 ratelimit_manager.cpp:547] Loaded 0 rate limit bans.
I20251021 18:06:46.210505 11733334 typesense_server_utils.cpp:536] Loaded 0 natural language search model(s).
I20251021 18:06:46.210541 11733334 typesense_server_utils.cpp:608] Starting API service...
I20251021 18:06:46.210631 11733683 typesense_server_utils.cpp:261] Since no --nodes argument is provided, starting a single node Typesense cluster.
I20251021 18:06:46.210649 11733684 batched_indexer.cpp:196] Starting batch indexer with 80 threads.
I20251021 18:06:46.210675 11733686 typesense_server_utils.cpp:551] Conversation garbage collector thread started.
W20251021 18:06:46.210709 11733683 typesense_server_utils.cpp:248] Found no matching interfaces, using loopback address as internal IP.
E20251021 18:06:46.210772 11733334 http_server.cpp:177] Failed to listen on 0.0.0.0:8108 - Operation not permitted
I20251021 18:06:46.210850 11733334 typesense_server_utils.cpp:615] Typesense API service has quit.
I20251021 18:06:46.211280 11733684 batched_indexer.cpp:201] BatchedIndexer skip_index: -9999
I20251021 18:06:46.211596 11733768 batched_indexer.cpp:353] Starting reference sequence thread.
E20251021 18:06:46.214960 11733683 server.cpp:1068] Fail to listen 127.0.0.1:8107
E20251021 18:06:46.214991 11733683 typesense_server_utils.cpp:297] Failed to start peering service</pre>
