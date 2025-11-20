From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modest: init at 0-unstable-2021-08-03
Date: Thu, 20 Nov 2025 19:05:23 +0000
Message-ID: <462886.rc2547319850@nixpkgs.nixlore.dev>
In-Reply-To: <462886.rc2543829589@nixpkgs.nixlore.dev>
References: <462886@nixpkgs.nixlore.dev> <462886.rc2543829589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462886#discussion_r2547319850
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modest/package.nix b/pkgs/by-name/mo/modest/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Fast HTML renderer implemented as a pure C99 library with no outside dependencies";
> +    homepage = "https://github.com/lexborisov/Modest";
> +    license = lib.licenses.lgpl21;
> +    maintainers = [ lib.maintainers.drupol ];
> +    platforms = lib.platforms.all;

I pushed an alternative based on what I found in `nixpkgs`, can you trigger a new build ?
