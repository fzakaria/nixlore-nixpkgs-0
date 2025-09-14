From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliases: correct extra "throw", add missing dates
Date: Sun, 14 Sep 2025 11:00:53 +0000
Message-ID: <442683.rc2347257672@nixpkgs.nixlore.dev>
In-Reply-To: <442683.patch.3d256aaf8adc@nixpkgs.nixlore.dev>
References: <442683@nixpkgs.nixlore.dev> <442683.patch.3d256aaf8adc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442683#discussion_r2347257672
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2472,14 +2445,14 @@ mapAliases {
>    v8 = throw "`v8` has been removed as it's unmaintained for several years and has vulnerabilites. Please migrate to `nodejs.libv8`"; # Added 2024-12-21
>    validphys2 = throw "validphys2 has been removed, since it has a broken dependency that was removed"; # Added 2024-08-21
>    vamp = {
> -    vampSDK = vamp-plugin-sdk;
> +    vampSDK = vamp-plugin-sdk; # Added 2020-03-26
>    }; # Added 2020-03-26

I think we should remove the outer date in these cases, too.
