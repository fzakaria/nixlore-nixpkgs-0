From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rt: 5.0.8 -> 6.0.3
Date: Sat, 05 Sep 2026 01:42:11 +0000
Message-ID: <559714.rc3939031635@nixpkgs.nixlore.dev>
In-Reply-To: <559714.patch.4cd2dc343c42@nixpkgs.nixlore.dev>
References: <559714@nixpkgs.nixlore.dev> <559714.patch.4cd2dc343c42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559714#discussion_r3939031635
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -16353,6 +16426,34 @@ with self;
> [...]
> +
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/K/KA/KAMELKEV/HTML-Query-${version}.tar.gz";
> +      hash = "sha256-HZocn4rE8YmmOi3JWDg7Y0kf2/Ap7gZYoJtVqu+vMIk=";
> +    };
> +
> +    buildInputs = with perlPackages; [
> +      HTMLTree

should be propagated: https://github.com/abw/HTML-Query/blob/0b784e0c4e312c534a0c6676c3cae846f57a171a/lib/HTML/Query.pm#L15
