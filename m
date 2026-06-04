From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/93] various: remove superflous pname usage
Date: Thu, 04 Jun 2026 10:09:34 +0000
Message-ID: <516961.rc3355178829@nixpkgs.nixlore.dev>
In-Reply-To: <516961.patch.bb7217832212@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev> <516961.patch.bb7217832212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961#discussion_r3355178829
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
> @@ -72,7 +72,7 @@ let
>        ];
>  
>        src =
> -        runCommandLocal "${pname}-src.zip"
> +        runCommandLocal "davinci-resolve-src.zip"

this use of `pname` seems valid since you can have different outputs depending on if you have the studio variant
