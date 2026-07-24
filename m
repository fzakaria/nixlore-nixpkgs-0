From: "vmfunc" <vmfunc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plume: init at 0-unstable-2026-07-23
Date: Fri, 24 Jul 2026 04:49:17 +0000
Message-ID: <545063.c5066255068@nixpkgs.nixlore.dev>
In-Reply-To: <545063@nixpkgs.nixlore.dev>
References: <545063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545063#issuecomment-5066255068
X-GitHub-Login: vmfunc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for taking a look! fair concern, though i'd lean towards landing it now and iterating in-tree.

i'm the author and the maintainer here, so i'm committed to keeping it green. ci runs `nix flake check` on every push, that's the package build, the full doctest suite, plus format and lint, so regressions surface immediately rather than rotting.

the `0-unstable` versioning is deliberate for now, same approach as my [sif](https://github.com/NixOS/nixpkgs/pull/488317) package: `nix-update --version=branch` tracks the repo so it stays current, and i'll cut a tagged release once it settles into a proper cadence. i'd rather have it in nixpkgs as unstable and keep it healthy than sit on it until some fuzzy "mature" bar.

totally open to any changes you'd want in the derivation itself.
