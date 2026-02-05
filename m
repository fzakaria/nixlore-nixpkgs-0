From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Imapsync: 2.290 -> 2.314
Date: Thu, 05 Feb 2026 13:01:07 +0000
Message-ID: <471264.rc2769044099@nixpkgs.nixlore.dev>
In-Reply-To: <471264.rc2649892390@nixpkgs.nixlore.dev>
References: <471264@nixpkgs.nixlore.dev> <471264.rc2649892390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471264#discussion_r2769044099
X-GitHub-Login: onny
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

so i'll leave it like this? because as far as i see release 1.05 is not on cpan
