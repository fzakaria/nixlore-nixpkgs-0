From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spandsp: fix url and patch UB on ppc64be
Date: Mon, 14 Sep 2026 20:09:45 +0000
Message-ID: <499147.rc4009125740@nixpkgs.nixlore.dev>
In-Reply-To: <499147.rc2982879192@nixpkgs.nixlore.dev>
References: <499147@nixpkgs.nixlore.dev> <499147.rc2982879192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499147#discussion_r4009125740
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

Well, Fedora is a trustworthy-enough source I suppose.
