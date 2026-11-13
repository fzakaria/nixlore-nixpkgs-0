From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] treewide: fix licenses
Date: Fri, 13 Nov 2026 16:54:36 +0000
Message-ID: <587622.rc4566164512@nixpkgs.nixlore.dev>
In-Reply-To: <587622.patch.2ddd32a2eb09@nixpkgs.nixlore.dev>
References: <587622@nixpkgs.nixlore.dev> <587622.patch.2ddd32a2eb09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587622#discussion_r4566164512
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sblim-sfcc/package.nix b/pkgs/by-name/sb/sblim-sfcc/package.nix
> @@ -26,7 +26,7 @@ stdenv.mkDerivation {
>    meta = {
>      description = "Small Footprint CIM Client Library";
>      homepage = "https://sourceforge.net/projects/sblim/";
> -    license = lib.licenses.cpl10;
> +    license = lib.licenses.epl10;

Is it not both?  The [Sourceforge page](https://sourceforge.net/projects/sblim/) makes it look that way.
