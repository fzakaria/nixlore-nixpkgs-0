From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victoriametrics: explicitly disable CGO
Date: Sat, 15 Nov 2025 15:05:34 +0000
Message-ID: <461921.rc2529945830@nixpkgs.nixlore.dev>
In-Reply-To: <461921.patch.18be5889eb20@nixpkgs.nixlore.dev>
References: <461921@nixpkgs.nixlore.dev> <461921.patch.18be5889eb20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461921#discussion_r2529945830
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/victoriametrics/package.nix b/pkgs/by-name/vi/victoriametrics/package.nix
> @@ -23,6 +23,7 @@ buildGoModule (finalAttrs: {
>    };
>  
>    vendorHash = null;
> +  env.CGO_ENABLED = 0;

~Does it make sense to add #461615 as comment, that could help later for reasoning why it was set and remember when we want to revert it?~

edit: nvm, the commit message includes it, so should be easy to remember.

Aside that lgtm.
