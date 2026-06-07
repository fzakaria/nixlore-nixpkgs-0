From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.daphne: 4.2.1 -> 4.2.2
Date: Sun, 07 Jun 2026 14:04:00 +0000
Message-ID: <529098.rc3369474294@nixpkgs.nixlore.dev>
In-Reply-To: <529098.patch.117f8de2f2bf@nixpkgs.nixlore.dev>
References: <529098@nixpkgs.nixlore.dev> <529098.patch.117f8de2f2bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529098#discussion_r3369474294
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/daphne/default.nix b/pkgs/development/python-modules/daphne/default.nix
> @@ -13,16 +13,16 @@
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "django";
>      repo = "daphne";
> -    tag = version;
> -    hash = "sha256-MPlvXcg7bBF1yaphjjMtnGsGpp6ca5GsgmXONw/V9Do=";
> +    tag = "v${finalAttrs.version}";

There is no v in tag.
