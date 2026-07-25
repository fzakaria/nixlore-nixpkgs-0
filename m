From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, appimageTools: support finalAttrs
Date: Sat, 25 Jul 2026 19:13:35 +0000
Message-ID: <498806.rc3650847893@nixpkgs.nixlore.dev>
In-Reply-To: <498806.rc3650578776@nixpkgs.nixlore.dev>
References: <498806@nixpkgs.nixlore.dev> <498806.rc3650578776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498806#discussion_r3650847893
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixinsight/package.nix b/pkgs/by-name/pi/pixinsight/package.nix
> @@ -163,13 +163,5 @@ buildFHSEnv {
> [...]
> -    homepage
> -    license
> -    maintainers
> -    platforms
> -    sourceProvenance
> -    hydraPlatforms
> -    ;
> +  inherit (pixinsight) meta;

iirc you can also do `meta = pixinsight.meta // {};` to get a new position info, i think? will have to check that though
