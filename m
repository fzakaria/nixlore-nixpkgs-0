From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Imapsync: 2.290 -> 2.314
Date: Mon, 29 Dec 2025 15:33:34 +0000
Message-ID: <471264.rc2651221967@nixpkgs.nixlore.dev>
In-Reply-To: <471264.rc2649892390@nixpkgs.nixlore.dev>
References: <471264@nixpkgs.nixlore.dev> <471264.rc2649892390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471264#discussion_r2651221967
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -16601,6 +16601,52 @@ with self;
>      };
>    };
>  
> +  HTTPDaemonSSL = buildPerlPackage {
> +    pname = "HTTP-Daemon-SSL";
> +    version = "1.05-01-5";
> +    src = fetchurl {
> +      url = "https://salsa.debian.org/perl-team/modules/packages/libhttp-daemon-ssl-perl/-/archive/debian/1.05-01-5/libhttp-daemon-ssl-perl-debian-1.05-01-5.tar.gz";

Keep in mind that 1.05_1 is not a standard authorized release like 1.04 is, but there are fixes in the latter version so it should be the one included most likely.
