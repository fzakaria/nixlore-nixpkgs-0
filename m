From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: drop packages unmaintained upstream
Date: Fri, 02 Jan 2026 07:01:12 +0000
Message-ID: <476061.rc2656968008@nixpkgs.nixlore.dev>
In-Reply-To: <476061.patch.0e01530cff2a@nixpkgs.nixlore.dev>
References: <476061@nixpkgs.nixlore.dev> <476061.patch.0e01530cff2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476061#discussion_r2656968008
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -397,6 +401,8 @@ mapAliases {
>    cataract = throw "'cataract' has been removed due to a lack of maintenace"; # Added 2025-08-25
>    cataract-unstable = throw "'cataract-unstable' has been removed due to a lack of maintenace"; # Added 2025-08-25
>    catch = throw "catch has been removed. Please upgrade to catch2 or catch2_3"; # Added 2025-08-21
> +  catnip-gtk4 = throw "'catnip-gtk4' has been removed, as it has been unmaintained since june 2023"; # Added 2026-01-01
> +  cdwe = throw "'cdwe' has been removed, as it has been unmaintained since june 2023"; # Added 2026-01-01

This is a silly direnv lol
