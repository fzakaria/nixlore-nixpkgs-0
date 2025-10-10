From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixPackageSets.{lix_2_93,git}.perl-bindings: init
Date: Fri, 10 Oct 2025 18:52:11 +0000
Message-ID: <435681.c3391840940@nixpkgs.nixlore.dev>
In-Reply-To: <435681@nixpkgs.nixlore.dev>
References: <435681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435681#issuecomment-3391840940
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that CppNix has [moved its associated libraries to a different passthru attr](https://github.com/NixOS/nixpkgs/blob/b5b2a913f87470c9502c8b7ba4db6e4f4d3317bd/pkgs/tools/package-management/nix/2_26/packaging/everything.nix#L152-L169) with 2.26.
This was similarly adopted by *nix-serve* in 5a9dcfd10ac62bfe826624aaf193a2c79d91b6ee.

For those reasons *nix-serve* currently [fails to build with Lix on *nixos-unstable*](https://git.lix.systems/lix-project/lix/issues/1007).
Meaning:

- the new passthru paths should be adopted by this PR as it is targeting *master*
- IMHO merging the PR is now a little bit more pressing (esp. with NixOS 25.11 coming up)

Please feel free to correct me if I'm off on any of that.
