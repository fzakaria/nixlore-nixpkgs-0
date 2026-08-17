From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebot: 5.2.1 -> 5.2.3
Date: Mon, 17 Aug 2026 07:01:08 +0000
Message-ID: <533518.rc3794374864@nixpkgs.nixlore.dev>
In-Reply-To: <533518.patch.9521f03d1ee8@nixpkgs.nixlore.dev>
References: <533518@nixpkgs.nixlore.dev> <533518.patch.9521f03d1ee8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533518#discussion_r3794374864
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filebot/package.nix b/pkgs/by-name/fi/filebot/package.nix
> @@ -24,11 +24,11 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "filebot";
> -  version = "5.2.1";
> +  version = "5.2.3";
>  
>    src = fetchurl {
>      url = "https://web.archive.org/web/20230917142929/https://get.filebot.net/filebot/FileBot_${finalAttrs.version}/FileBot_${finalAttrs.version}-portable.tar.xz";

The link needs to be updated.
