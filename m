From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] geoserver: 2.27.2 -> 2.28.1
Date: Wed, 03 Dec 2025 09:11:35 +0000
Message-ID: <467409.rc2584250940@nixpkgs.nixlore.dev>
In-Reply-To: <467409.patch.60c783c04b09@nixpkgs.nixlore.dev>
References: <467409@nixpkgs.nixlore.dev> <467409.patch.60c783c04b09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467409#discussion_r2584250940
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geoserver/extensions.nix b/pkgs/by-name/ge/geoserver/extensions.nix
> @@ -21,7 +21,7 @@ let
>        inherit buildInputs version;
>  
>        src = fetchzip {
> -        url = "mirror://sourceforge/geoserver/GeoServer/${version}/extensions/geoserver-${version}-${name}-plugin.zip";
> +        url = "https://sourceforge.net/projects/geoserver/files/GeoServer/${version}/extensions/geoserver-${version}-${name}-plugin.zip";

Ideally, this could be reverted next time.
