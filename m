From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] martin: adding darwin support
Date: Tue, 01 Dec 2026 02:11:30 +0000
Message-ID: <594959.rc4748290607@nixpkgs.nixlore.dev>
In-Reply-To: <594959.patch.0c01904e411d@nixpkgs.nixlore.dev>
References: <594959@nixpkgs.nixlore.dev> <594959.patch.0c01904e411d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594959#discussion_r4748290607
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/martin/package.nix b/pkgs/by-name/ma/martin/package.nix
> @@ -128,6 +132,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
>          asl20
>        ];
>      teams = [ lib.teams.geospatial ];
> -    platforms = lib.platforms.unix;
> +    platforms = lib.platforms.unix ++ [ "aarch64-darwin" ];

No need for this change
