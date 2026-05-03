From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] statix: use molybdenumsoftware fork
Date: Sun, 03 May 2026 06:30:20 +0000
Message-ID: <516044.rc3177728472@nixpkgs.nixlore.dev>
In-Reply-To: <516044.patch.17ae63697dd9@nixpkgs.nixlore.dev>
References: <516044@nixpkgs.nixlore.dev> <516044.patch.17ae63697dd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516044#discussion_r3177728472
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/statix/package.nix b/pkgs/by-name/st/statix/package.nix
> @@ -3,44 +3,35 @@
> [...]
>  
> -  cargoHash = "sha256-Pi1q2qNLjQYr3Wla7rqrktNm0StszB2klcfzwAnF3tE=";
> +  cargoHash = "sha256-lODAnIGw8MncMT5xicWORSbCChn2HQXENsOStJYHepQ=";
>  
>    buildFeatures = lib.optional withJson "json";
>  
> -  # tests are failing on darwin
> -  doCheck = !stdenv.hostPlatform.isDarwin;

Would be nice if someone could test this for me.
