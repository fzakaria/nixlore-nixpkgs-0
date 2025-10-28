From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python-aliases: cleanup and keep sorted
Date: Tue, 28 Oct 2025 12:58:28 +0000
Message-ID: <456439.rc2469485831@nixpkgs.nixlore.dev>
In-Reply-To: <456439.patch.76a7fa035199@nixpkgs.nixlore.dev>
References: <456439@nixpkgs.nixlore.dev> <456439.patch.76a7fa035199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456439#discussion_r2469485831
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -464,7 +457,6 @@ mapAliases {
>    xsser = throw "'xsser' has been renamed to/replaced by '"xsser'" "xsser; # Converted to throw 2025-10-28
>    Yapsy = throw "'Yapsy' has been renamed to/replaced by 'yapsy'" yapsy; # Converted to throw 2025-10-28
>    z3 = throw "'z3' has been renamed to/replaced by 'z3-solver'" z3-solver; # Converted to throw 2025-10-28
> -  zc_buildout_nix = throw "zc_buildout_nix was pinned to a version no longer compatible with other modules";

Same here.
