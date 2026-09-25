From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb{,2-server}: fix license
Date: Fri, 25 Sep 2026 11:55:46 +0000
Message-ID: <566337.rc4104239899@nixpkgs.nixlore.dev>
In-Reply-To: <566337.patch.3d936cbb36dc@nixpkgs.nixlore.dev>
References: <566337@nixpkgs.nixlore.dev> <566337.patch.3d936cbb36dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566337#discussion_r4104239899
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/influxdb/package.nix b/pkgs/by-name/in/influxdb/package.nix
> @@ -100,7 +100,10 @@ buildGoModule (finalAttrs: {
>  
>    meta = {
>      description = "Open-source distributed time series database";
> -    license = lib.licenses.mit;
> +    license = with lib.licenses; [
> +      asl20
> +      mit
> +    ];

Any source for this? From what I could tell 1.12.2 was MIT: https://github.com/influxdata/influxdb/blob/v1.12.2/README.md
