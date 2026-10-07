From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 19.3.2 -> 19.4.1
Date: Wed, 07 Oct 2026 18:37:43 +0000
Message-ID: <565473.rc4210587947@nixpkgs.nixlore.dev>
In-Reply-To: <565473.patch.6cf9bacbaf46@nixpkgs.nixlore.dev>
References: <565473@nixpkgs.nixlore.dev> <565473.patch.6cf9bacbaf46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565473#discussion_r4210587947
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab/package.nix b/pkgs/by-name/gi/gitlab/package.nix
> @@ -346,7 +346,7 @@ let
>        SKIP_FRONTEND_ISLANDS_BUILD = lib.optionalString (!gitlabEnterprise) "true";
>  
>        SKIP_YARN_INSTALL = 1;
> -      NODE_OPTIONS = "--max-old-space-size=8192";
> +      NODE_OPTIONS = "--max-old-space-size=16384";

urgh ;)
