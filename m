From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rt: 5.0.8 -> 6.0.3
Date: Sat, 05 Sep 2026 01:40:10 +0000
Message-ID: <559714.rc3939026670@nixpkgs.nixlore.dev>
In-Reply-To: <559714.patch.4cd2dc343c42@nixpkgs.nixlore.dev>
References: <559714@nixpkgs.nixlore.dev> <559714.patch.4cd2dc343c42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559714#discussion_r3939026670
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -7948,6 +7968,35 @@ with self;
> [...]
> +
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/K/KA/KAMELKEV/CSS-Inliner-${version}.tar.gz";
> +      hash = "sha256-Gg8EvQmdctFcI0PTRcSsF/b7B7gPCeLckGtMIv4jKYo=";
> +    };
> +
> +    buildInputs = with perlPackages; [
> +      HTMLTree

should be propagated: https://github.com/kamelkev/CSS-Inliner/blob/666ab2fd52f7d41cb90c7762b988ef25ac20fad8/lib/CSS/Inliner/TreeBuilder.pm#L11
