From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.albumentationsx: disable telemetry by default
Date: Sat, 08 Aug 2026 11:35:35 +0000
Message-ID: <546159.c5225923907@nixpkgs.nixlore.dev>
In-Reply-To: <546159@nixpkgs.nixlore.dev>
References: <546159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546159#issuecomment-5225923907
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 546159`
Commit: `19b9ea6e7c531a31baf9591b6de2b524e0e7664e`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.albumentationsx
- python314Packages.albumentationsx
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.albumentationsx
- python314Packages.albumentationsx
- tests.config-nix-unit

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tests.config-nix-unit

  :white_check_mark: 2 packages built:

- python313Packages.albumentationsx
- python314Packages.albumentationsx

---

tests.config-nix-unit
<pre>error: filesystem error: in posix_stat: failed to determine attributes for the specified path: Operation not permitted [&quot;/nix/var/nix/profiles/per-user/root/channels&quot;]</pre>
