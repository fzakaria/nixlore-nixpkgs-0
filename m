From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] math-preview: use nodejs_24
Date: Fri, 16 Jan 2026 23:49:46 +0000
Message-ID: <480514.rc2700344544@nixpkgs.nixlore.dev>
In-Reply-To: <480514.rc2700340769@nixpkgs.nixlore.dev>
References: <480514@nixpkgs.nixlore.dev> <480514.rc2700340769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480514#discussion_r2700344544
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/math-preview/package.nix b/pkgs/by-name/ma/math-preview/package.nix
> @@ -18,7 +19,15 @@ buildNpmPackage rec {
> [...]
> +    # FIXME: remove in next release
> +    (fetchpatch {
> +      url = "https://gitlab.com/matsievskiysv/math-preview/-/commit/24ce83f020f4105ddb3d49f466f24736fd60c29a.patch";
> +      hash = "sha256-6844jGzt3mfr9vwwykjmZ3zablh+aSRxkxSkv6KyWao=";
> +    })
> +  ];
> +
> +  npmDepsHash = "sha256-IzJszTaa8NMGRadRdBetfQXJfyjVKKYveTzbPOr07Sw=";

https://github.com/user-attachments/assets/01dfe6bd-1ecb-457a-9321-63ae1cbf2cd2
