From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.HTTPDaemon: 6.16 -> 6.17
Date: Sat, 30 May 2026 19:56:33 +0000
Message-ID: <525990.rc3329230734@nixpkgs.nixlore.dev>
In-Reply-To: <525990.rc3329168473@nixpkgs.nixlore.dev>
References: <525990@nixpkgs.nixlore.dev> <525990.rc3329168473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525990#discussion_r3329230734
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -16652,7 +16652,7 @@ with self;
>  
>    HTTPDaemon = buildPerlPackage {
>      pname = "HTTP-Daemon";
> -    version = "6.16";
> +    version = "6.17";
>      src = fetchurl {
>        url = "mirror://cpan/authors/id/O/OA/OALDERS/HTTP-Daemon-6.16.tar.gz";

🤦🏻‍♂️ Sorry, fix coming up as soon as I've actually rebuilt with the right version.
