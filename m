From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] {gcc9,gcc10,gcc11,gcc12}: drop
Date: Tue, 19 Aug 2025 14:54:55 +0000
Message-ID: <435019.rc2285536770@nixpkgs.nixlore.dev>
In-Reply-To: <435019.patch.f3186c59589c@nixpkgs.nixlore.dev>
References: <435019@nixpkgs.nixlore.dev> <435019.patch.f3186c59589c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435019#discussion_r2285536770
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -846,8 +849,9 @@ mapAliases {
>    gmailieer = throw "'gmailieer' has been renamed to/replaced by 'lieer'"; # Converted to throw 2024-10-17
>    gmnisrv = throw "'gmnisrv' has been removed due to lack of maintenance upstream"; # Added 2025-06-07
>    gmp4 = throw "'gmp4' is end-of-life, consider using 'gmp' instead"; # Added 2024-12-24
> -  gnatboot11 = gnat-bootstrap11;
> -  gnatboot12 = gnat-bootstrap12;
> +  gnat11 = throw "gnat11 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2025-08-08
> +  gnat-bootstrap11 = throw "gnat-bootstrap11 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2025-08-08
> +  gnatboot11 = throw "gnatboot11 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2025-08-08

This is in the `{gcc11,gfortran11,gdc11,gnat11,gnat-bootstrap11}: drop` commit - is the removed `gnatboot12` line here intentional? Probably belongs in a later commit.
