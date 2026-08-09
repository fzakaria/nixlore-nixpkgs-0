From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moshi: 0.2.5 -> 0.2.12
Date: Sun, 09 Aug 2026 12:03:19 +0000
Message-ID: <550748.c5231415973@nixpkgs.nixlore.dev>
In-Reply-To: <550748@nixpkgs.nixlore.dev>
References: <550748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550748#issuecomment-5231415973
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550748`
Commit: `e891ccf29f451dc79ee09719673aa106f4da50d7`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- moshi
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- moshi
- tests.config-nix-unit

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tests.config-nix-unit

  :white_check_mark: 1 package built:

- moshi

---

tests.config-nix-unit
<pre>error: filesystem error: in posix_stat: failed to determine attributes for the specified path: Operation not permitted [&quot;/nix/var/nix/profiles/per-user/root/channels&quot;]</pre>
