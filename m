From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gprojector: 3.1.0 -> 3.4.8 and unreadable text fix
Date: Wed, 01 Jul 2026 16:46:14 +0000
Message-ID: <451953.rc3507681328@nixpkgs.nixlore.dev>
In-Reply-To: <451953.patch.6752cf4aa80e@nixpkgs.nixlore.dev>
References: <451953@nixpkgs.nixlore.dev> <451953.patch.6752cf4aa80e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451953#discussion_r3507681328
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gprojector/package.nix b/pkgs/by-name/gp/gprojector/package.nix
> @@ -11,11 +11,11 @@
>  
>  stdenvNoCC.mkDerivation rec {
>    pname = "gprojector";
> -  version = "3.1.0";
> +  version = "3.4.6";

The latest version is 3.4.8, and they seem to remove the archives for older versions. So it doesn't build atm
