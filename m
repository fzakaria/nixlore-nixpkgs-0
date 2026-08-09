From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.146.0 -> 0.147.0
Date: Sun, 09 Aug 2026 15:34:06 +0000
Message-ID: <550443.c5232308313@nixpkgs.nixlore.dev>
In-Reply-To: <550443@nixpkgs.nixlore.dev>
References: <550443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550443#issuecomment-5232308313
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550443`
Commit: `0753abf47c9efa535e3589674e19069c4bae5f9a`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- codex
- t3code
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- codex
- t3code
- tests.config-nix-unit

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tests.config-nix-unit

  :white_check_mark: 2 packages built:

- codex
- t3code

---

tests.config-nix-unit
<pre>error: filesystem error: in posix_stat: failed to determine attributes for the specified path: Operation not permitted [&quot;/nix/var/nix/profiles/per-user/root/channels&quot;]</pre>
