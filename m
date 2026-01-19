From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] math-preview: use nodejs_24
Date: Mon, 19 Jan 2026 16:15:27 +0000
Message-ID: <480514.rc2705376399@nixpkgs.nixlore.dev>
In-Reply-To: <480514.rc2700340769@nixpkgs.nixlore.dev>
References: <480514@nixpkgs.nixlore.dev> <480514.rc2700340769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480514#discussion_r2705376399
X-GitHub-Login: aduh95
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

I tried to stick to https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning with https://github.com/NixOS/nixpkgs/pull/480514/commits/780e964667ddea1a98a4a71ea67c0264781df74c, PTAL
