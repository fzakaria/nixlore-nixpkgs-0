From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlyoffice-documentserver: add document-{templates,formats}
Date: Mon, 18 May 2026 13:49:14 +0000
Message-ID: <521578.rc3259406969@nixpkgs.nixlore.dev>
In-Reply-To: <521578.patch.e9c2b96139a4@nixpkgs.nixlore.dev>
References: <521578@nixpkgs.nixlore.dev> <521578.patch.e9c2b96139a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521578#discussion_r3259406969
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onlyoffice-documentserver/package.nix b/pkgs/by-name/on/onlyoffice-documentserver/package.nix
> @@ -181,6 +189,9 @@ let
>        mkdir -p $out/var/www/onlyoffice/documentserver/server/schema
>        cp -r ${server-src}/schema/* $out/var/www/onlyoffice/documentserver/server/schema
>  
> +      mkdir -p $out/var/www/onlyoffice/documentserver/document-templates
> +      cp -r ${document-templates-src}/* $out/var/www/onlyoffice/documentserver/document-templates

would it be neater to `ln -s` this or does that not work? (onlyoffice can be picky about symlinks)
