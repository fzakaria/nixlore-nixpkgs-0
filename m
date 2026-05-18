From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlyoffice-documentserver: add document-{templates,formats}
Date: Mon, 18 May 2026 14:16:00 +0000
Message-ID: <521578.rc3259588087@nixpkgs.nixlore.dev>
In-Reply-To: <521578.rc3259406969@nixpkgs.nixlore.dev>
References: <521578@nixpkgs.nixlore.dev> <521578.rc3259406969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521578#discussion_r3259588087
X-GitHub-Login: RaitoBezarius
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

I can give it a try
