From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zeroclaw: 0.5.1 -> 0.7.5; update maintainer
Date: Wed, 13 May 2026 08:33:22 +0000
Message-ID: <519665.rc3232688380@nixpkgs.nixlore.dev>
In-Reply-To: <519665.patch.5c7ff6878be0@nixpkgs.nixlore.dev>
References: <519665@nixpkgs.nixlore.dev> <519665.patch.5c7ff6878be0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519665#discussion_r3232688380
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zeroclaw/zeroclaw-web/default.nix b/pkgs/by-name/ze/zeroclaw/zeroclaw-web/default.nix
> @@ -10,7 +10,9 @@ buildNpmPackage (finalAttrs: {
>  
>    sourceRoot = "${finalAttrs.src.name}/web";
>  
> -  npmDepsHash = "sha256-4+raDJ7+w+RpdeZs2PJL10IWzfoT5B3EpOxsLUnlrRc=";
> +  npmDepsHash = "sha256-DVL9kov8y1Eh3BM2Rpw+KbTDL6/AvT/epknM2X/Gf3E=";
> +
> +  patches = [ ./add-api-generated-stub.patch ];

Perhaps it would be nice to have a comment explaining why this patch is needed and whether it needs to be removed at the next bump.
