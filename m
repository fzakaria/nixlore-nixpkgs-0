From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-inkjet-printer-workforce-840-series: init at 1.0.0
Date: Sat, 09 Aug 2025 13:08:44 +0000
Message-ID: <428670.rc2264702202@nixpkgs.nixlore.dev>
In-Reply-To: <428670.r3102950335@nixpkgs.nixlore.dev>
References: <428670@nixpkgs.nixlore.dev> <428670.r3102950335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428670#discussion_r2264702202
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-workforce-840-series/package.nix b/pkgs/by-name/ep/epson-workforce-840-series/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +
> +  patches = [
> +    ./eps_raster_print-cast.patch
> +    ./include-raster-helper.patch
> +  ];
> +
> +  preConfigure = ''
> +    chmod u+x configure

Could this be an issue caused by unpacking the tar files without preserving the permissions of the files contained within?
