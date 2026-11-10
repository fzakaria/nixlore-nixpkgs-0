From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npc: fix build with system aws-lc
Date: Tue, 10 Nov 2026 18:05:23 +0000
Message-ID: <586284.r5846892381@nixpkgs.nixlore.dev>
In-Reply-To: <586284@nixpkgs.nixlore.dev>
References: <586284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586284#pullrequestreview-5846892381
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you @haylinmoore!
```
$ nix run nixpkgs/dd4a6fe#npc status
current local time is 2026-11-10 18:05:12 +0000
last fetched cache at 2026-11-08 15:24:30 +0000

master                2026-11-08 15:08:50 +0000
nixpkgs-unstable      2026-11-06 15:06:19 +0000
nixos-unstable-small  2026-11-07 16:53:37 +0000
nixos-unstable        2026-11-05 10:58:29 +0000
nixpkgs-26.05-darwin  2026-11-06 14:54:12 +0000
nixos-26.05-small     2026-11-08 00:45:04 +0000
nixos-26.05           2026-11-05 07:53:23 +0000
nixpkgs-25.11-darwin  2026-07-01 11:22:33 +0000
nixos-25.11-small     2026-06-30 17:39:43 +0000
nixos-25.11           2026-06-30 19:19:49 +0000
```
## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · dc787595799b1e75538f3afb37434ee59c57446a → dd4a6fe1200f00cdc307d5515b7f3500369b0f54

Expand this for a reproducible command.
```sh
npb --base dc787595799b1e75538f3afb37434ee59c57446a --head 6c7cc24748a9835ffab629ca0855981de8d8f4ac --patch 6c7cc24748a9835ffab629ca0855981de8d8f4ac...dd4a6fe1200f00cdc307d5515b7f3500369b0f54 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ✅ · 1 package
- `npc`

### `aarch64-linux`

❌ → ✅ · 1 package
- `npc`

### `aarch64-darwin`

❌ → ✅ · 1 package
- `npc`

Reviewed-by: samestep <samestep@users.noreply.github.com>
