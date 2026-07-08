From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogebra6: 6-0-794-0 -> 6-0-804-0
Date: Wed, 08 Jul 2026 12:53:06 +0000
Message-ID: <486962.rc3544065277@nixpkgs.nixlore.dev>
In-Reply-To: <486962.rc2823964764@nixpkgs.nixlore.dev>
References: <486962@nixpkgs.nixlore.dev> <486962.rc2823964764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486962#discussion_r3544065277
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geogebra6/package.nix b/pkgs/by-name/ge/geogebra6/package.nix
> @@ -41,9 +41,8 @@ let
>      src = fetchurl {
>        urls = [
>          "https://download.geogebra.org/installers/6.0/GeoGebra-Linux64-Portable-${version}.zip"
> -        "https://web.archive.org/web/20230824011801/https://download.geogebra.org/installers/6.0/GeoGebra-Linux64-Portable-${version}.zip"

I would also suggest to keep the archive.org links.
