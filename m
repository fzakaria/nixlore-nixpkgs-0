From: "colin-heffernan" <colin-heffernan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: arkenfox-userjs: Add means of applying user overrides
Date: Sun, 07 Dec 2025 23:17:41 +0000
Message-ID: <468822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468822
X-GitHub-Login: colin-heffernan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of the standard usage of Arkenfox is applying overrides to the `user.js` file. Per its own wiki[1]:
> **EVERYONE** will need some "overrides"

The *normal* way this is accomplished is by maintaining a separate `user-overrides.js` file and running a provided patcher script. I think adding a package override option to emulate this behavior in the Nix package would be a useful addition for most users. A flake to do this does exist[2], but I think having the option included in the standard package would be useful. With help, I am willing to write the patch to do this. Thanks!

[1] [3.1 Overrides](https://github.com/arkenfox/user.js/wiki/3.1-Overrides)
[2] [dwarfmaster/arkenfox-nixos](https://github.com/dwarfmaster/arkenfox-nixos)

Maintainers: @linsui @Guanran928

Edit: Formatting.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/468822
