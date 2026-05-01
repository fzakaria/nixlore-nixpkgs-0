From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-web: nodejs_20 EOL -> nodejs_22
Date: Fri, 01 May 2026 19:43:14 +0000
Message-ID: <515337.rc3174873578@nixpkgs.nixlore.dev>
In-Reply-To: <515337.rc3172617577@nixpkgs.nixlore.dev>
References: <515337@nixpkgs.nixlore.dev> <515337.rc3172617577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515337#discussion_r3174873578
X-GitHub-Login: pyrox0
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

> Upstream [is on Node 24](https://github.com/jellyfin/jellyfin-web/blob/master/.nvmrc?rgh-link-date=2026-05-01T08%3A35%3A41.000Z)

This commit isn't in a packaged release yet, so I don't think it applies here yet. Once a release with that commit in it makes it to a stable release, then a `nodejs_22` -> `nodejs_24` bump should work
