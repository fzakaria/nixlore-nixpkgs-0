From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-key-value-aio: drop pytest-xdist due to test crashes
Date: Wed, 28 Jan 2026 09:07:31 +0000
Message-ID: <484275.c3809960364@nixpkgs.nixlore.dev>
In-Reply-To: <484275@nixpkgs.nixlore.dev>
References: <484275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484275#issuecomment-3809960364
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484275`
Commit: `ab1565e2c95a5838062c9e0a8ecae67262670420`

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.py-key-value-aio
- python313Packages.py-key-value-aio.dist
- python313Packages.pydocket
- python313Packages.pydocket.dist

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.py-key-value-aio
- python313Packages.py-key-value-aio.dist
- python313Packages.pydocket
- python313Packages.pydocket.dist

---
### `x86_64-darwin`

  :white_check_mark: 10 packages built:

- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.py-key-value-aio
- python313Packages.py-key-value-aio.dist
- python313Packages.pydocket
- python313Packages.pydocket.dist

---
### `aarch64-darwin`

  :x: 10 packages failed to build:

- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.py-key-value-aio
- python313Packages.py-key-value-aio.dist
- python313Packages.pydocket
- python313Packages.pydocket.dist

---

Error logs: `aarch64-darwin`

python313Packages.py-key-value-aio
<pre>tests/stores/elasticsearch/test_elasticsearch.py .ssssssssssssssssssssss [ 23%]
ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [ 25%]
ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [ 27%]
ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [ 29%]
ssssssssssssssssssssssssssssssssssssss                                   [ 30%]
tests/stores/filetree/test_filetree.py ................................. [ 30%]
.................................s                                       [ 31%]
tests/stores/memcached/test_memcached.py sssssssssssssssssssssssssssssss [ 32%]
ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [ 34%]
ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [ 36%]
ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [ 38%]
sssssssssssssssssssssssss                                                [ 39%]
tests/stores/memory/test_memory.py ..................................... [ 40%]
...............................                                          [ 40%]
tests/stores/redis/test_redis.py sssssssssssssssssssssssssssssssssssssss [ 41%]
ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [ 43%]
ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [ 45%]
ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [ 47%]
sssssssssssssssssssssssss                                                [ 48%]
tests/stores/rocksdb/test_rocksdb.py ...../nix/store/h3h3sshkpinf3bhv9j96kiizsgh9rwwn-pytest-check-hook/nix-support/setup-hook: line 23: 54784 Trace/BPT trap: 5          /nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>
