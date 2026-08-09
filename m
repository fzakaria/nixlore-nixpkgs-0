From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiomysql: cleanup, fix
Date: Sun, 09 Aug 2026 17:28:15 +0000
Message-ID: <550649.c5232789487@nixpkgs.nixlore.dev>
In-Reply-To: <550649@nixpkgs.nixlore.dev>
References: <550649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550649#issuecomment-5232789487
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550649`
Commit: `420dfdd437eeede76a4462b0f390216dca324321`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- spoolman

  :white_check_mark: 3 packages built:

- python313Packages.aiomysql
- python314Packages.aiomysql
- tests.config-nix-unit

---
### `aarch64-linux`

  :x: 1 package failed to build:

- spoolman

  :white_check_mark: 3 packages built:

- python313Packages.aiomysql
- python314Packages.aiomysql
- tests.config-nix-unit

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- spoolman
- tests.config-nix-unit

  :white_check_mark: 2 packages built:

- python313Packages.aiomysql
- python314Packages.aiomysql

---

tests.config-nix-unit
<pre>error: filesystem error: in posix_stat: failed to determine attributes for the specified path: Operation not permitted [&quot;/nix/var/nix/profiles/per-user/root/channels&quot;]</pre>
