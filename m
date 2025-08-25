From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-inkjet-printer-workforce-840-series: init at 1.0.0
Date: Mon, 25 Aug 2025 20:18:24 +0000
Message-ID: <428670.rc2299034575@nixpkgs.nixlore.dev>
In-Reply-To: <428670.patch.19502c059b62@nixpkgs.nixlore.dev>
References: <428670@nixpkgs.nixlore.dev> <428670.patch.19502c059b62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428670#discussion_r2299034575
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-inkjet-printer-workforce-840-series/package.nix b/pkgs/by-name/ep/epson-inkjet-printer-workforce-840-series/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +    license = with lib.licenses; [
> +      lgpl21
> +      epson
> +    ];
> +    maintainers = with lib.maintainers; [ heichro ];
> +    platforms = [
> +      "x86_64-linux"
> +      "i686-linux"

I think you need a different download link for this package; maybe 

1. https://download.ebz.epson.net/dsc/f/01/00/01/68/39/569d01971dbb7027963a94878578a8fc22828fc4/epson-inkjet-printer-workforce-840-series_1.0.0-1lsb3.2_i386.deb
2. https://download.ebz.epson.net/dsc/f/01/00/01/68/39/81c8d357aac1a4d76ccbe1391c679d2a63a88537/epson-inkjet-printer-workforce-840-series-1.0.0-1lsb3.2.i486.rpm

Did you test on a i686 machine or just build?
