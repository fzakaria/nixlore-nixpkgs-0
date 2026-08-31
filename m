From: "dweee" <dweee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu: 2606 -> 2606a
Date: Mon, 31 Aug 2026 20:26:02 +0000
Message-ID: <558511.c5484095081@nixpkgs.nixlore.dev>
In-Reply-To: <558511@nixpkgs.nixlore.dev>
References: <558511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558511#issuecomment-5484095081
X-GitHub-Login: dweee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result
Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
Command: `nixpkgs-review pr 558511 --checkout commit`
Commit: `37d455a42de8d1e5ff6f5cd409bfedeff4466f83`
---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- dolphin-emu

aarch64-linux (via rosetta-builder on the same box, just remembered I can test building it with this!) and x86_64-linux on my NixOS machine coming up next. passthru.tests were fine too, although darwin showed 2606.1, this is different to the current version (2606)'s output so probably a bug somewhere there.
