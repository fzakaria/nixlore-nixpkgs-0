From: "Error-undef" <Error-undef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verifpal: 0.31.2 -> 0.52.0
Date: Fri, 22 May 2026 06:25:26 +0000
Message-ID: <513283.rc3286293952@nixpkgs.nixlore.dev>
In-Reply-To: <513283.rc3284066646@nixpkgs.nixlore.dev>
References: <513283@nixpkgs.nixlore.dev> <513283.rc3284066646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513283#discussion_r3286293952
X-GitHub-Login: Error-undef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/verifpal/package.nix b/pkgs/by-name/ve/verifpal/package.nix
> @@ -1,24 +1,21 @@
> [...]
>    };
>  
> -  vendorHash = "sha256-Vg375DBPvurRpwl918AGQU+wJGnB1tYisgch9FA+Y/g=";
> -
> -  nativeBuildInputs = [ pigeon ];
> +  cargoHash = "sha256-7aW3ppvtnqgmBtuwVkM1jPjtSRtB1dSjpogz0XfzKpM=";
>  
>    subPackages = [ "cmd/verifpal" ];

fixed, thank you
