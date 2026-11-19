From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poptracker: 0.35.4 -> 0.36.0
Date: Thu, 19 Nov 2026 17:37:03 +0000
Message-ID: <590491.rc4632650613@nixpkgs.nixlore.dev>
In-Reply-To: <590491.rc4632126202@nixpkgs.nixlore.dev>
References: <590491@nixpkgs.nixlore.dev> <590491.rc4632126202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590491#discussion_r4632650613
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poptracker/package.nix b/pkgs/by-name/po/poptracker/package.nix
> @@ -15,35 +15,39 @@
> [...]
> -    hash = "sha256-ilnBVwzd/tdolchgjz5EsMou7fMWT0xU/gTC+HBnDjU=";
> +    hash = "sha256-1zLWY+/qQ8/YH/Ts6HqgyRuQWmW03S1ruxI3ZDtUBtY=";
>      fetchSubmodules = true;
>    };
>  
>    passthru.updateScript = nix-update-script { };
>  
> -  patches = [ ./assets-path.diff ];

The patch is obsolete since 0.36.0: upstream now searches ../share/poptracker/assets relative to the binary, and meson install puts the assets there. See black-sliver/PopTracker#597 and black-sliver/PopTracker@0a08646230ad72a04fa15307e485332e853c7bad
