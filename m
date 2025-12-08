From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mopidy{,Packages}: move into python Packages
Date: Mon, 08 Dec 2025 14:07:58 +0000
Message-ID: <468955.rc2598779581@nixpkgs.nixlore.dev>
In-Reply-To: <468955.patch.167abcccba5a@nixpkgs.nixlore.dev>
References: <468955@nixpkgs.nixlore.dev> <468955.patch.167abcccba5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468955#discussion_r2598779581
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1080,7 +1080,54 @@ mapAliases {
>    mono4 = mono6; # Added 2025-08-25
>    mono5 = mono6; # Added 2025-08-25
>    mono-addins = throw "mono-addins has been removed due to its dependency on the removed mono4. Consider alternative frameworks or migrate to newer .NET technologies."; # Added 2025-08-25
> -  monotoneViz = throw "monotoneViz was removed because it relies on a broken version of graphviz"; # Added 2025-10-19
> +  monotoneViz = throw "monotoneViz was removed because it relies on a broken version of graphviz"; # added 2025-10-19
> +  mopidy-bandcamp = mopidy.extensions.mopidy-bandcamp; # added 2025-10-30

Please use warnAlias to skip migration phase for them from nothing to warning #466458
