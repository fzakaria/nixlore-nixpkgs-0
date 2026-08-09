From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ggml: 0.18.0 -> 0.19.0
Date: Sun, 09 Aug 2026 10:23:01 +0000
Message-ID: <550662.c5231009007@nixpkgs.nixlore.dev>
In-Reply-To: <550662@nixpkgs.nixlore.dev>
References: <550662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550662#issuecomment-5231009007
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550662`
Commit: `dab05b16117a15c9635d30ba6799585fed8e9a18`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- ggml
- python313Packages.ggml-python
- python314Packages.ggml-python
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- ggml
- python313Packages.ggml-python
- python314Packages.ggml-python
- tests.config-nix-unit

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tests.config-nix-unit

  :white_check_mark: 3 packages built:

- ggml
- python313Packages.ggml-python
- python314Packages.ggml-python

---

tests.config-nix-unit
<pre>error: filesystem error: in posix_stat: failed to determine attributes for the specified path: Operation not permitted [&quot;/nix/var/nix/profiles/per-user/root/channels&quot;]</pre>
