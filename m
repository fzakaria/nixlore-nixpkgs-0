From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rubyPackages: update, pin rails
Date: Wed, 17 Sep 2025 20:28:24 +0000
Message-ID: <443679.rc2356696392@nixpkgs.nixlore.dev>
In-Reply-To: <443679.rc2355259929@nixpkgs.nixlore.dev>
References: <443679@nixpkgs.nixlore.dev> <443679.rc2355259929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443679#discussion_r2356696392
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
> @@ -225,51 +369,35 @@
> [...]
>      platforms = [ ];
>      source = {
>        remotes = [ "https://rubygems.org" ];
> -      sha256 = "1la4h74fxbx0dlb7mh3mkyh0vns25l3q87221vm7fg9pcx9qfy91";
> +      sha256 = "0myj0rii0pnmwfhd117dydx0x2g76012jdlakca0362z6lidnvi4";
>        type = "gem";
>      };
> -    version = "4.28.0";

cf-uaac >= 4.28.0 is incompatible with github-pages-health-check < 1.3.0.
