From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut2004: init at OldUnreal patch 3374-preview-23
Date: Fri, 25 Sep 2026 14:27:24 +0000
Message-ID: <519077.rc4105500013@nixpkgs.nixlore.dev>
In-Reply-To: <519077.patch.e746bfdc57ff@nixpkgs.nixlore.dev>
References: <519077@nixpkgs.nixlore.dev> <519077.patch.e746bfdc57ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519077#discussion_r4105500013
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut2004/game.nix b/pkgs/by-name/ut/ut2004/game.nix
> @@ -0,0 +1,172 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = ''
> +      Unreal Tournament 2004 with OldUnreal patch ${patch-version}.
> +      Pin ut2004Packages.image to avoid downloading the disc image when build tools are updated (for example libarchive) at the cost of extra disk space.
> +      To save disk space, pin ut2004Packages.data instead of ut2004Packages.image to avoid downloading the disc image when the patch is updated.
> +    '';

Please split the description and use both attributes `description` and `longDescription` instead.
