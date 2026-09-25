From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb{,2-server}: fix license
Date: Fri, 25 Sep 2026 11:57:51 +0000
Message-ID: <566337.rc4104254043@nixpkgs.nixlore.dev>
In-Reply-To: <566337.patch.3d936cbb36dc@nixpkgs.nixlore.dev>
References: <566337@nixpkgs.nixlore.dev> <566337.patch.3d936cbb36dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566337#discussion_r4104254043
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/influxdb2-server/package.nix b/pkgs/by-name/in/influxdb2-server/package.nix
> @@ -138,7 +138,10 @@ buildGoModule {
>  
>    meta = {
>      description = "Open-source distributed time series database";
> -    license = lib.licenses.mit;
> +    license = with lib.licenses; [
> +      asl20
> +      mit
> +    ];

Same here. v2 seems to be MIT only as well
