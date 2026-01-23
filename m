From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlyoffice-documentserver: reintroduce mobile assets
Date: Fri, 23 Jan 2026 10:37:00 +0000
Message-ID: <483023.rc2720665932@nixpkgs.nixlore.dev>
In-Reply-To: <483023.patch.b80b16d3bbb9@nixpkgs.nixlore.dev>
References: <483023@nixpkgs.nixlore.dev> <483023.patch.b80b16d3bbb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483023#discussion_r2720665932
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/x2/x2t/package.nix b/pkgs/by-name/x2/x2t/package.nix
> @@ -173,13 +264,20 @@ let
>        mkdir -p ./node_modules/optipng-bin/vendor
>        ln -s ${optipng}/bin/optipng ./node_modules/optipng-bin/vendor/optipng
>  
> -      grunt --force
> +      grunt

this notably should help catch errors more proactively
