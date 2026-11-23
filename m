From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystfel: fix 404 homepage and download URLs
Date: Mon, 23 Nov 2026 12:52:12 +0000
Message-ID: <592106.rc4666061682@nixpkgs.nixlore.dev>
In-Reply-To: <592106.rc4666044695@nixpkgs.nixlore.dev>
References: <592106@nixpkgs.nixlore.dev> <592106.rc4666044695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592106#discussion_r4666061682
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crystfel/package.nix b/pkgs/by-name/cr/crystfel/package.nix
> @@ -223,7 +223,7 @@ stdenv.mkDerivation rec {
>    pname = "crystfel";
>    version = "0.13.0";
>    src = fetchurl {
> -    url = "https://www.desy.de/~twhite/crystfel/crystfel-${version}.tar.gz";
> +    url = "http://crystfel.pages.desy.de/crystfel-${version}.tar.gz";

Would be even better if we can fetch it with `fetchFromGitLab` from https://gitlab.desy.de/thomas.white/crystfel
