From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luaPackages.cqueues: 20200726.52-0 -> 20261006.52-0
Date: Tue, 06 Oct 2026 23:07:19 +0000
Message-ID: <571065.rc4201276594@nixpkgs.nixlore.dev>
In-Reply-To: <571065.rc4201268600@nixpkgs.nixlore.dev>
References: <571065@nixpkgs.nixlore.dev> <571065.rc4201268600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571065#discussion_r4201276594
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinnacle/package.nix b/pkgs/by-name/pi/pinnacle/package.nix
> @@ -63,7 +63,8 @@ let
>  
>      postConfigure = ''
>        substituteInPlace "$rockspecFilename" \
> -        --replace-fail '"compat53 ~> 0.14"' '"compat53 >= 0.14"'
> +        --replace-fail '"compat53 ~> 0.14"' '"compat53 >= 0.14"' \

Probably a good idea, tbh.
