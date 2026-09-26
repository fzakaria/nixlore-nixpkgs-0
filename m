From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: fix homepages [6/10]
Date: Sat, 26 Sep 2026 11:41:52 +0000
Message-ID: <567133.rc4111266111@nixpkgs.nixlore.dev>
In-Reply-To: <567133.patch.68b8fd144501@nixpkgs.nixlore.dev>
References: <567133@nixpkgs.nixlore.dev> <567133.patch.68b8fd144501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567133#discussion_r4111266111
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tk/generic.nix b/pkgs/development/libraries/tk/generic.nix
> @@ -97,7 +97,7 @@ tcl.mkTclDerivation {
>  
>    meta = {
>      description = "Widget toolkit that provides a library of basic elements for building a GUI in many different programming languages";
> -    homepage = "https://www.tcl.tk/";
> +    homepage = "https://core.tcl-lang.org/tk/home";

that's the development home page. the regular home page is tcl-lang.org
