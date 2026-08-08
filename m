From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.euporie: relax imagesize
Date: Sat, 08 Aug 2026 23:33:18 +0000
Message-ID: <550639.c5228748596@nixpkgs.nixlore.dev>
In-Reply-To: <550639@nixpkgs.nixlore.dev>
References: <550639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550639#issuecomment-5228748596
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550639`
Commit: `eccf11767ed007311e5d0db8e3085afc3d74ec9c`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.euporie
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.euporie
- tests.config-nix-unit

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tests.config-nix-unit

  :white_check_mark: 1 package built:

- python313Packages.euporie

---

tests.config-nix-unit
<pre>error: filesystem error: in posix_stat: failed to determine attributes for the specified path: Operation not permitted [&quot;/nix/var/nix/profiles/per-user/root/channels&quot;]</pre>
