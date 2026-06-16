From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.DBDCSV: fix build, 0.60 -> 0.62
Date: Tue, 16 Jun 2026 02:28:56 +0000
Message-ID: <531173.rc3417764379@nixpkgs.nixlore.dev>
In-Reply-To: <531173.rc3409738660@nixpkgs.nixlore.dev>
References: <531173@nixpkgs.nixlore.dev> <531173.rc3409738660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531173#discussion_r3417764379
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -9731,6 +9731,9 @@ with self;
>        url = "mirror://cpan/authors/id/H/HM/HMBRAND/DBD-CSV-0.60.tgz";
>        hash = "sha256-AYuDow95mXm8jDwwRMixyAAc32C9w+dGhIgYGVJUtOc=";
>      };
> +    patches = [

TIL about `includes`, thanks. However, I used `excludes` instead as it’s more semantic for this case. Amended and pushed.
