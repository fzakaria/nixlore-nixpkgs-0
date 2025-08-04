From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Mon, 04 Aug 2025 07:37:16 +0000
Message-ID: <430180.rc2250659625@nixpkgs.nixlore.dev>
In-Reply-To: <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev> <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2250659625
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/checkinstall/package.nix b/pkgs/by-name/ch/checkinstall/package.nix
> @@ -76,7 +76,7 @@ stdenv.mkDerivation rec {
>  
>    meta = {
>      homepage = "https://checkinstall.izto.org/";
> -    description = "Tool for automatically generating Slackware, RPM or Debian packages when doing `make install'";
> +    description = "Tool for automatically generating Slackware, RPM or Debian packages when doing `make install`";

Does it make sense to use code blocks in description, aka will they be rendered correctly? Seems like elsewhere we use just single quotes?
