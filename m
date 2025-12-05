From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bbox: init at 0.6.2; t-rex: drop
Date: Fri, 05 Dec 2025 14:08:02 +0000
Message-ID: <445739.rc2592819496@nixpkgs.nixlore.dev>
In-Reply-To: <445739.patch.3e8164eaac40@nixpkgs.nixlore.dev>
References: <445739@nixpkgs.nixlore.dev> <445739.patch.3e8164eaac40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445739#discussion_r2592819496
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bb/bbox/package.nix b/pkgs/by-name/bb/bbox/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    downloadPage = "https://github.com/bbox-services/bbox/";
> +    changelog = "https://github.com/bbox-services/bbox/blob/${finalAttrs.src.tag}/CHANGELOG.md";
> +    license = with lib.licenses; [
> +      asl20
> +      # or
> +      mit
> +    ];
> +    teams = [ lib.teams.geospatial ];

Don't you want to add yourself as maintainer as well?
