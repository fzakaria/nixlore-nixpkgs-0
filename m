From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sandbox-runtime: 0.0.68 -> 0.0.71
Date: Sat, 08 Aug 2026 13:20:26 +0000
Message-ID: <550479.c5226283329@nixpkgs.nixlore.dev>
In-Reply-To: <550479@nixpkgs.nixlore.dev>
References: <550479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550479#issuecomment-5226283329
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550479`
Commit: `f7036eb34953e4053a6726b1f7e2fbe5b1e335e6`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- sandbox-runtime
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- sandbox-runtime
- tests.config-nix-unit

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tests.config-nix-unit

  :white_check_mark: 1 package built:

- sandbox-runtime

---

tests.config-nix-unit
<pre>error: filesystem error: in posix_stat: failed to determine attributes for the specified path: Operation not permitted [&quot;/nix/var/nix/profiles/per-user/root/channels&quot;]</pre>
