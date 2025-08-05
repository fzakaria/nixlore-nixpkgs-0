From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Tue, 05 Aug 2025 01:39:39 +0000
Message-ID: <430180.rc2252910038@nixpkgs.nixlore.dev>
In-Reply-To: <430180.rc2250659625@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev> <430180.rc2250659625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2252910038
X-GitHub-Login: siraben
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

Sometimes we use single quotes, sometimes we use backticks, this one uses a backtick and a single quote, so I arbitrarily chose backtick.
