From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cutlass: 4.6.1 -> 4.6.2
Date: Sat, 08 Aug 2026 22:06:51 +0000
Message-ID: <550605.c5228420144@nixpkgs.nixlore.dev>
In-Reply-To: <550605@nixpkgs.nixlore.dev>
References: <550605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550605#issuecomment-5228420144
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550605`
Commit: `dc64a4d270c7940263843ffacab85ded5983f443`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- cudaPackages.cutlass
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- cudaPackages.cutlass
- tests.config-nix-unit

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tests.config-nix-unit

---

tests.config-nix-unit
<pre>error: filesystem error: in posix_stat: failed to determine attributes for the specified path: Operation not permitted [&quot;/nix/var/nix/profiles/per-user/root/channels&quot;]</pre>
