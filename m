From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-inkjet-printer-workforce-840-series: init at 1.0.0
Date: Mon, 25 Aug 2025 20:17:19 +0000
Message-ID: <428670.rc2299032649@nixpkgs.nixlore.dev>
In-Reply-To: <428670.patch.19502c059b62@nixpkgs.nixlore.dev>
References: <428670@nixpkgs.nixlore.dev> <428670.patch.19502c059b62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428670#discussion_r2299032649
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-inkjet-printer-workforce-840-series/package.nix b/pkgs/by-name/ep/epson-inkjet-printer-workforce-840-series/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +        };
> +      }
> +      ```
> +    '';
> +    downloadPage = "http://download.ebz.epson.net/dsc/du/02/DriverDownloadInfo.do?LG2=EN&CN2=&DSCMI=16839&DSCCHK=3d7bc6bdfca08006abfb859fb1967183156a7252";
> +    license = with lib.licenses; [
> +      lgpl21
> +      epson

this is the epson avasys license; the license here is https://download.ebz.epson.net/la/linux/inkjet_for_linux.html

I suspect you either need to use unfree (like citrix does) or make a new entry. My preference is just to use unfree.
