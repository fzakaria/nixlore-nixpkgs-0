From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninjabrain-bot: init at 1.5.2
Date: Sun, 21 Jun 2026 09:00:24 +0000
Message-ID: <531299.r4538582593@nixpkgs.nixlore.dev>
In-Reply-To: <531299@nixpkgs.nixlore.dev>
References: <531299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531299#pullrequestreview-4538582593
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for reaching out. I don't have merging permissions, so my review won't be very helpful. And please remember that we are all volunteers here, real life comes first.

In the meantime, you can install the package like this:
```nix
home.packages = [
  (pkgs.callPackage ./ninjabrain.nix { })
];
```
Where `./ninjabrain.nix` is the package file that you added in this PR. Alternatively, you can also [patch nixpkgs](https://wiki.nixos.org/wiki/Nixpkgs/Patching_Nixpkgs)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 531299`
Commit: `42c56240b4e40dd4bddf9805328db8b557219a55`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ninjabrain-bot

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ninjabrain-bot

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- ninjabrain-bot

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- ninjabrain-bot

Reviewed-by: PerchunPak <PerchunPak@users.noreply.github.com>
