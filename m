From: "heichro" <heichro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-inkjet-printer-workforce-840-series: init at 1.0.0
Date: Wed, 13 Aug 2025 19:33:53 +0000
Message-ID: <428670.rc2274423395@nixpkgs.nixlore.dev>
In-Reply-To: <428670.rc2264700781@nixpkgs.nixlore.dev>
References: <428670@nixpkgs.nixlore.dev> <428670.rc2264700781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428670#discussion_r2274423395
X-GitHub-Login: heichro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-workforce-840-series/package.nix b/pkgs/by-name/ep/epson-workforce-840-series/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  pname = "epson-inkjet-printer-workforce-840-series";
> +  version = "1.0.0";
> +
> +  src = fetchurl {
> +    # NOTE: Don't forget to update the webarchive link too!
> +    urls = [
> +      "https://download.ebz.epson.net/dsc/op/stable/SRPMS/${pname}-${version}-1lsb3.2.src.rpm"
> +      "https://web.archive.org/web/https://download.ebz.epson.net/dsc/op/stable/SRPMS/${pname}-${version}-1lsb3.2.src.rpm"

It's been a while since I started developing this derivation and had been using it locally for quite some time without any problems.
But sometime in 2024, the Epson link returned a 403 error when accessed without a browser.
In September 2024, I then asked for help in the chat (just for the sake of completeness, here is the link: https://matrix.to/#/!RRerllqmbATpmbJgCn:nixos.org/$UlvZEGmFxF4bEMX2x68dl_0NKQcYNeNMkrLEacxbe88?via=lossy.network&via=matrix.org&via=tchncs.de) and was given the advice to add and use the archive.org link.
Currently, the Epson link does not seem to generate a 403 error, but I will check again.

Can I just leave both links there? The hash is the same, if I'm not mistaken.
