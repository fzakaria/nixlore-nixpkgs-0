From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spandsp: fix url and patch UB on ppc64be
Date: Tue, 24 Mar 2026 16:35:08 +0000
Message-ID: <499147.rc2982879192@nixpkgs.nixlore.dev>
In-Reply-To: <499147.patch.10a4220c8ac2@nixpkgs.nixlore.dev>
References: <499147@nixpkgs.nixlore.dev> <499147.patch.10a4220c8ac2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499147#discussion_r2982879192
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spandsp/default.nix b/pkgs/development/libraries/spandsp/default.nix
> @@ -7,7 +7,7 @@
>  (callPackage ./common.nix { }) rec {
>    version = "0.0.6";
>    src = fetchurl {
> -    url = "https://www.soft-switch.org/downloads/spandsp/spandsp-${version}.tar.gz";
> +    url = "https://src.fedoraproject.org/lookaside/pkgs/spandsp/spandsp-${version}.tar.gz/897d839516a6d4edb20397d4757a7ca3/spandsp-${version}.tar.gz";

Why not the Internet Archive? There's a capture from Feb 2026: https://web.archive.org/web/20260205180948/https://www.soft-switch.org/downloads/spandsp/spandsp-0.0.6.tar.gz

As an aside, finding the commit that corresponds to that version and fetching it from GitHub would be nice, but upstream doesn't believe in Git tags :(. https://github.com/NixOS/nixpkgs/commit/7b6d33a591a541af26564fd5e3312fbc4782d387 is dated Sep 2, 2014, so that might help with digging through the history to find the commit.
