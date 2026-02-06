From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Imapsync: 2.290 -> 2.314
Date: Fri, 06 Feb 2026 08:04:31 +0000
Message-ID: <471264.rc2772838598@nixpkgs.nixlore.dev>
In-Reply-To: <471264.rc2649892390@nixpkgs.nixlore.dev>
References: <471264@nixpkgs.nixlore.dev> <471264.rc2649892390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471264#discussion_r2772838598
X-GitHub-Login: motiejus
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

Looks like `salsa.debian.org` _is_ the new upstream. Or at least I couldn't find a "more" upstream one.
