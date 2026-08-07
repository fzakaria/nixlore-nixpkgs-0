From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.devito: 4.8.22 -> 4.8.23
Date: Fri, 07 Aug 2026 22:07:32 +0000
Message-ID: <550313.c5222545143@nixpkgs.nixlore.dev>
In-Reply-To: <550313@nixpkgs.nixlore.dev>
References: <550313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550313#issuecomment-5222545143
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550313`
Commit: `ca2629f85046bb7dd7fee24f45632ed826ad0361`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.devito
- python314Packages.devito
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.devito
- python314Packages.devito
- tests.config-nix-unit

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tests.config-nix-unit

  :white_check_mark: 2 packages built:

- python313Packages.devito
- python314Packages.devito

---

tests.config-nix-unit
<pre>error: filesystem error: in posix_stat: failed to determine attributes for the specified path: Operation not permitted [&quot;/nix/var/nix/profiles/per-user/root/channels&quot;]</pre>
