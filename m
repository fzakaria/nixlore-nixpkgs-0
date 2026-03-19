From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luaPackages.{md5,utf8,lsqlite3}: init
Date: Thu, 19 Mar 2026 23:51:08 +0000
Message-ID: <501450.rc2963330322@nixpkgs.nixlore.dev>
In-Reply-To: <501450.patch.436c49734705@nixpkgs.nixlore.dev>
References: <501450@nixpkgs.nixlore.dev> <501450.patch.436c49734705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501450#discussion_r2963330322
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olympus-unwrapped/package.nix b/pkgs/by-name/ol/olympus-unwrapped/package.nix
> @@ -15,16 +15,7 @@ let
> [...]
> -        src = fetchzip {
> -          url = "http://lua.sqlite.org/home/zip/lsqlite3_v096.zip";
> -          hash = "sha256-Mq409A3X9/OS7IPI/KlULR6ZihqnYKk/mS/W/2yrGBg=";
> -        };
> -        buildInputs = [ sqlite.dev ];
> -      })
> -
> +      lsqlite3

should be a separate commit really
