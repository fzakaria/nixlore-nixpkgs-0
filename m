From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ra-multiplex: 0.2.5 -> lspmux 0.3.0
Date: Mon, 27 Oct 2025 14:23:19 +0000
Message-ID: <456210.rc2465886544@nixpkgs.nixlore.dev>
In-Reply-To: <456210.patch.7554a7371314@nixpkgs.nixlore.dev>
References: <456210@nixpkgs.nixlore.dev> <456210.patch.7554a7371314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456210#discussion_r2465886544
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2231,6 +2292,7 @@ mapAliases {
>    rambox-pro = rambox; # Added 2022-12-12
>    rapidjson-unstable = lib.warnOnInstantiate "'rapidjson-unstable' has been renamed to 'rapidjson'" rapidjson; # Added 2024-07-28
>    rargs = throw "'rargs' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
> +  ra-multiplex = lib.warnOnInstantiate "'ra-multiplex' has been renamed to/replaced by 'lspmux'" lspmux; # Added 2025-10-27

question: Perhaps this should throw?
It's a breaking change, as the `mainProgram` has been renamed to `lspmux` too.
