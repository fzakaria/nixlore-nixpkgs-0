From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-web: nodejs_20 EOL -> nodejs_22
Date: Fri, 01 May 2026 08:35:41 +0000
Message-ID: <515337.rc3172617577@nixpkgs.nixlore.dev>
In-Reply-To: <515337.patch.fca9336d6dbf@nixpkgs.nixlore.dev>
References: <515337@nixpkgs.nixlore.dev> <515337.patch.fca9336d6dbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515337#discussion_r3172617577
X-GitHub-Login: purcell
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

Upstream [is on Node 24](https://github.com/jellyfin/jellyfin-web/blob/master/.nvmrc) — should we use that one instead, or perhaps even better, just the default version, rather than being conservative here?
