From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rocketcea: init at 1.2.1
Date: Sat, 27 Dec 2025 08:04:05 +0000
Message-ID: <474253.rc2649015117@nixpkgs.nixlore.dev>
In-Reply-To: <474253.patch.36ac05e431d6@nixpkgs.nixlore.dev>
References: <474253@nixpkgs.nixlore.dev> <474253.patch.36ac05e431d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474253#discussion_r2649015117
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7202,6 +7202,12 @@
> [...]
>      keys = [ { fingerprint = "9484 44FC E03B 05BA 5AB0  591E C37B 1C1D 44C7 86EE"; } ];
>    };
> +  duranmartin = {
> +    name = "Duran Martin";
> +    email = "duranjeppe@gmail.com";
> +    github = "duranmartin";
> +    githubId = 44565686;
> +  };

Maintainer entry should be added in a separate commit (within this PR! don't open a new one) that _precedes_ newly added content
