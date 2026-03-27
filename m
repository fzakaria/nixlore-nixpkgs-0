From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librespot: migrate to by-name, modernize derivation
Date: Fri, 27 Mar 2026 05:31:47 +0000
Message-ID: <497265.rc2999072270@nixpkgs.nixlore.dev>
In-Reply-To: <497265.patch.525d9c75f694@nixpkgs.nixlore.dev>
References: <497265@nixpkgs.nixlore.dev> <497265.patch.525d9c75f694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497265#discussion_r2999072270
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The guidelines given suggest that this should be retained for this package with the path being updated.

> Note that callPackage definitions in all-packages.nix with custom arguments should not be removed. That is a backwards-incompatible change because it changes the .override interface. Such packages may still be moved to pkgs/by-name however, in order to avoid the slightly superficial choice of directory / category in which the default.nix file was placed, but please keep the definition in all-packages.nix using callPackage. See also [changing implicit attribute defaults](https://github.com/NixOS/nixpkgs/tree/c7e10647eadb53b7cf3552a53e8bb33c8248c8c3/pkgs/by-name#changing-implicit-attribute-defaults). [^1]

[^1]: https://github.com/NixOS/nixpkgs/tree/c7e10647eadb53b7cf3552a53e8bb33c8248c8c3/pkgs/by-name#manual-migration-guidelines
