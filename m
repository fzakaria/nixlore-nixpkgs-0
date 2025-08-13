From: "heichro" <heichro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-inkjet-printer-workforce-840-series: init at 1.0.0
Date: Wed, 13 Aug 2025 19:34:06 +0000
Message-ID: <428670.rc2274423930@nixpkgs.nixlore.dev>
In-Reply-To: <428670.rc2264700946@nixpkgs.nixlore.dev>
References: <428670@nixpkgs.nixlore.dev> <428670.rc2264700946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428670#discussion_r2274423930
X-GitHub-Login: heichro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-workforce-840-series/package.nix b/pkgs/by-name/ep/epson-workforce-840-series/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +
> +let
> +  srcdirs = {
> +    filter = "epson-inkjet-printer-filter-1.0.0";
> +    driver = "epson-inkjet-printer-workforce-840-series-1.0.0";
> +  };
> +in
> +stdenv.mkDerivation rec {

Thanks for pointing that out. It's been a while since I started developing this derivation and had been using it locally for quite some time.
I've changed it as suggested and am now using the new pattern.
