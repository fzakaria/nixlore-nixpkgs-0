From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.deltalake: 1.4.2 -> 1.6.2
Date: Sat, 08 Aug 2026 19:35:30 +0000
Message-ID: <550456.c5227766626@nixpkgs.nixlore.dev>
In-Reply-To: <550456@nixpkgs.nixlore.dev>
References: <550456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550456#issuecomment-5227766626
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550456`
Commit: `05236e7a8f80e001b1aa5b0b492a0344f235b5b6`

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

  :x: 1 package failed to build:

- tests.config-nix-unit

  :white_check_mark: 4 packages built:

- python313Packages.daft
- python313Packages.deltalake
- python314Packages.daft
- python314Packages.deltalake

---

tests.config-nix-unit
<pre>error: filesystem error: in posix_stat: failed to determine attributes for the specified path: Operation not permitted [&quot;/nix/var/nix/profiles/per-user/root/channels&quot;]</pre>
