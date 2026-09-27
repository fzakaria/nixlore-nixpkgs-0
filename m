From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] treewide: fix homepages [5/10]
Date: Sun, 27 Sep 2026 09:00:09 +0000
Message-ID: <566993.rc4114732397@nixpkgs.nixlore.dev>
In-Reply-To: <566993.patch.2a59030f9dee@nixpkgs.nixlore.dev>
References: <566993@nixpkgs.nixlore.dev> <566993.patch.2a59030f9dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566993#discussion_r4114732397
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quattrocento/package.nix b/pkgs/by-name/qu/quattrocento/package.nix
> @@ -23,7 +23,7 @@ stdenvNoCC.mkDerivation rec {
>    '';
>  
>    meta = {
> -    homepage = "http://www.impallari.com/quattrocento/";
> +    homepage = "https://fonts.google.com/specimen/Quattrocento";

(Same question about not having a homepage at all here)
