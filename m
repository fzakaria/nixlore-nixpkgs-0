From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: enable structuredAttrs
Date: Wed, 12 Aug 2026 16:42:49 +0000
Message-ID: <551612.rc3768431058@nixpkgs.nixlore.dev>
In-Reply-To: <551612.patch.1716f7964658@nixpkgs.nixlore.dev>
References: <551612@nixpkgs.nixlore.dev> <551612.patch.1716f7964658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551612#discussion_r3768431058
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix
> @@ -117,6 +117,8 @@ stdenv.mkDerivation (finalAttrs: {
>      };
>    };
>  
> +  __structuredAttrs = true;

maybe a silly nit but can you put this towards the top 😅 
That or we'll just save this for a jq update
