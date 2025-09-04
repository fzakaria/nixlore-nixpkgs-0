From: "heichro" <heichro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-inkjet-printer-workforce-840-series: init at 1.0.0
Date: Thu, 04 Sep 2025 14:53:19 +0000
Message-ID: <428670.rc2322464201@nixpkgs.nixlore.dev>
In-Reply-To: <428670.rc2299034575@nixpkgs.nixlore.dev>
References: <428670@nixpkgs.nixlore.dev> <428670.rc2299034575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428670#discussion_r2322464201
X-GitHub-Login: heichro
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

The `i686-linux` part has been removed accordingly.
