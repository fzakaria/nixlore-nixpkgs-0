From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.deltalake: 1.4.2 -> 1.6.2
Date: Sat, 08 Aug 2026 12:26:51 +0000
Message-ID: <550456.c5226097533@nixpkgs.nixlore.dev>
In-Reply-To: <550456@nixpkgs.nixlore.dev>
References: <550456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550456#issuecomment-5226097533
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550456`
Commit: `30c0cc1252cd59c967d0042db4e219a5156924a6`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.daft
- python313Packages.deltalake
- python314Packages.daft
- python314Packages.deltalake
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.daft
- python313Packages.deltalake
- python314Packages.daft
- python314Packages.deltalake
- tests.config-nix-unit

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- python313Packages.daft
- python314Packages.daft
- tests.config-nix-unit

  :white_check_mark: 2 packages built:

- python313Packages.deltalake
- python314Packages.deltalake

---

Error logs: `aarch64-darwin`

python313Packages.daft
<pre>    File &quot;/nix/store/3iqfzlxf1ilrddapz3q4qwxrfzfl765y-python3.13-ray-2.56.1/lib/python3.13/site-packages/ray/_private/node.py&quot;, line 1372, in start_head_processes
      self.start_gcs_server()
      ~~~~~~~~~~~~~~~~~~~~~^^
    File &quot;/nix/store/3iqfzlxf1ilrddapz3q4qwxrfzfl765y-python3.13-ray-2.56.1/lib/python3.13/site-packages/ray/_private/node.py&quot;, line 1144, in start_gcs_server
      self._ray_params.gcs_server_port = wait_for_persisted_port(
                                         ~~~~~~~~~~~~~~~~~~~~~~~^
          self._session_dir,
          ^^^^^^^^^^^^^^^^^^
          self._node_id,
          ^^^^^^^^^^^^^^
          GCS_SERVER_PORT_NAME,
          ^^^^^^^^^^^^^^^^^^^^^
      )
      ^
    File &quot;python/ray/_raylet.pyx&quot;, line 417, in ray._raylet.wait_for_persisted_port
  RuntimeError: Timed out waiting for file /tmp/ray/session_2026-08-08_11-58-30_334913_75129/gcs_server_port_845a943dc2fab4b47eb7671ad5e6435c3e41af623c61c54e47e98b39

assert -15 == 0
 +  where -15 = CompletedProcess(args=[&#x27;/nix/store/nvj4m47x6c3n3kqfk70fk5y598x8c4s8-python3-3.13.14/bin/python3.13&#x27;, &#x27;-c&#x27;, &#x27;\nimport r...y/session_2026-08-08_11-58-30_334913_75129/gcs_server_port_845a943dc2fab4b47eb7671ad5e6435c3e41af623c61c54e47e98b39\n&#x27;).returncode
=== 2 failed, 58832 passed, 2620 skipped, 5039 warnings in 162.93s (0:02:42) ===</pre>

python314Packages.daft
<pre>    File &quot;/nix/store/kvyx83nk8qqlgwq2amvy7g8szci4h0gz-python3.14-ray-2.56.1/lib/python3.14/site-packages/ray/_private/node.py&quot;, line 1372, in start_head_processes
      self.start_gcs_server()
      ~~~~~~~~~~~~~~~~~~~~~^^
    File &quot;/nix/store/kvyx83nk8qqlgwq2amvy7g8szci4h0gz-python3.14-ray-2.56.1/lib/python3.14/site-packages/ray/_private/node.py&quot;, line 1144, in start_gcs_server
      self._ray_params.gcs_server_port = wait_for_persisted_port(
                                         ~~~~~~~~~~~~~~~~~~~~~~~^
          self._session_dir,
          ^^^^^^^^^^^^^^^^^^
          self._node_id,
          ^^^^^^^^^^^^^^
          GCS_SERVER_PORT_NAME,
          ^^^^^^^^^^^^^^^^^^^^^
      )
      ^
    File &quot;python/ray/_raylet.pyx&quot;, line 417, in ray._raylet.wait_for_persisted_port
  RuntimeError: Timed out waiting for file /tmp/ray/session_2026-08-08_12-20-42_305823_41040/gcs_server_port_59fe0a9b65c5a2ec8b5cf6ad5d34e1187012b70911821922ce196775

assert -15 == 0
 +  where -15 = CompletedProcess(args=[&#x27;/nix/store/i9q7np6h9bwa3ps6937lpwarkqw0izbf-python3-3.14.6/bin/python3.14&#x27;, &#x27;-c&#x27;, &#x27;\nimport ra...y/session_2026-08-08_12-20-42_305823_41040/gcs_server_port_59fe0a9b65c5a2ec8b5cf6ad5d34e1187012b70911821922ce196775\n&#x27;).returncode
=== 2 failed, 58832 passed, 2620 skipped, 5039 warnings in 164.36s (0:02:44) ===</pre>

tests.config-nix-unit
<pre>error: filesystem error: in posix_stat: failed to determine attributes for the specified path: Operation not permitted [&quot;/nix/var/nix/profiles/per-user/root/channels&quot;]</pre>
