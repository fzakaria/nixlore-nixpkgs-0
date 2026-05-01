From: "epireyn" <epireyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-web: nodejs_20 EOL -> nodejs_22
Date: Fri, 01 May 2026 08:58:48 +0000
Message-ID: <515337.rc3172671001@nixpkgs.nixlore.dev>
In-Reply-To: <515337.rc3172617577@nixpkgs.nixlore.dev>
References: <515337@nixpkgs.nixlore.dev> <515337.rc3172617577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515337#discussion_r3172671001
X-GitHub-Login: epireyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyfin-web/package.nix b/pkgs/by-name/je/jellyfin-web/package.nix
> @@ -24,7 +24,7 @@ buildNpmPackage (finalAttrs: {
>        hash = "sha256-Nrh4BNlhJyzj9cXQ6Yr7349r5H+4r9W3aldcg9+J6dU=";
>      };
>  
> -  nodejs = nodejs_20; # does not build with 22
> +  nodejs = nodejs_22;

Oddly enough, it does not build with the NodeJS 24 packaged here, since it comes with npm 11.11.0 and upstream expects npm <= 11.0.0 (iirc)
