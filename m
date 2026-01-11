From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: remove by-name overrides
Date: Sun, 11 Jan 2026 13:22:49 +0000
Message-ID: <474456.rc2679538628@nixpkgs.nixlore.dev>
In-Reply-To: <474456.r3647680149@nixpkgs.nixlore.dev>
References: <474456@nixpkgs.nixlore.dev> <474456.r3647680149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474456#discussion_r2679538628
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -753,6 +753,7 @@ mapAliases {
>    guile-disarchive = throw "'guile-disarchive' has been renamed to/replaced by 'disarchive'"; # Converted to throw 2025-10-27
>    guile-sdl = throw "guile-sdl has been removed, as it was broken"; # Added 2025-08-25
>    gutenprintBin = gutenprint-bin; # Added 2025-08-21
> +  gwrap = throw "'gwrap' alias has been removed. Correct name of the package is 'g-wrap'"; # Added 2025-12-27

Maybe it should be a warning first? I'm not too opposed against throwing immediately.
