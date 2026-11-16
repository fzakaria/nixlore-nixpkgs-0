From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.affine-gaps: follow upstream rename to affinegaps
Date: Mon, 16 Nov 2026 21:58:43 +0000
Message-ID: <589193.rc4592177084@nixpkgs.nixlore.dev>
In-Reply-To: <589193.patch.ddab2dd70d19@nixpkgs.nixlore.dev>
References: <589193@nixpkgs.nixlore.dev> <589193.patch.ddab2dd70d19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589193#discussion_r4592177084
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -80,6 +80,7 @@ mapAliases {
>    adbc-driver-bigquery = throw "'adbc-driver-bigquery' has been removed due to being archived upstream"; # added 2026-08-05
>    adbc-driver-snowflake = throw "'adbc-driver-snowflake' has been removed due to being archived upstream"; # added 2026-08-05
>    advocate = throw "'advocate' has been removed due to being archived upstream and unused"; # added 2026-07-01
> +  affine-gaps = throw "'affine-gaps' was renamed to affinegaps"; # Added 2026-11-16

I wouldn't care about this being breaking since it was already broken before, but this _could_ be a non-throwing alias instead
