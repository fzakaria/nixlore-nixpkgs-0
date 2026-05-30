From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.HTTPDaemon: 6.16 -> 6.17
Date: Sat, 30 May 2026 19:01:33 +0000
Message-ID: <525990.rc3329168473@nixpkgs.nixlore.dev>
In-Reply-To: <525990.patch.6faf86656418@nixpkgs.nixlore.dev>
References: <525990@nixpkgs.nixlore.dev> <525990.patch.6faf86656418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525990#discussion_r3329168473
X-GitHub-Login: de11n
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

You'll need to update the URL and hash too.
