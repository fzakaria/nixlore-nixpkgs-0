From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs-replicate: 4.0.0 -> 4.1.0
Date: Sun, 10 May 2026 22:03:46 +0000
Message-ID: <518216.c4416462875@nixpkgs.nixlore.dev>
In-Reply-To: <518216@nixpkgs.nixlore.dev>
References: <518216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518216#issuecomment-4416462875
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 518216`
Commit: `4856366f15a1cbfdd8ff5becfcf805baba82df43`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- tests.config-nix-unit
- zfs-replicate
- zfs-replicate.dist

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- tests.config-nix-unit
- zfs-replicate
- zfs-replicate.dist

---
### `x86_64-darwin`

  :white_check_mark: 3 packages built:

- tests.config-nix-unit
- zfs-replicate
- zfs-replicate.dist

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tests.config-nix-unit

  :white_check_mark: 2 packages built:

- zfs-replicate
- zfs-replicate.dist

---

Error logs: `aarch64-darwin`

tests.config-nix-unit
<pre>warning: `--gc-roots-dir&#x27; not specified
error: filesystem error: in posix_stat: failed to determine attributes for the specified path: Operation not permitted [&quot;/nix/var/nix/profiles/per-user/root/channels&quot;]</pre>
