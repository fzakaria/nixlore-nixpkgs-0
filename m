From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] river: 0.4.7 -> 0.4.8
Date: Fri, 07 Aug 2026 22:14:57 +0000
Message-ID: <550190.c5222653011@nixpkgs.nixlore.dev>
In-Reply-To: <550190@nixpkgs.nixlore.dev>
References: <550190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550190#issuecomment-5222653011
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550190`
Commit: `8fa5e04c87aa4f1bfcc324b11eef525dce76a389`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- river
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- river
- tests.config-nix-unit

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tests.config-nix-unit

---

tests.config-nix-unit
<pre>error: filesystem error: in posix_stat: failed to determine attributes for the specified path: Operation not permitted [&quot;/nix/var/nix/profiles/per-user/root/channels&quot;]</pre>
