From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python-aliases: cleanup and keep sorted
Date: Tue, 28 Oct 2025 12:58:20 +0000
Message-ID: <456439.rc2469485427@nixpkgs.nixlore.dev>
In-Reply-To: <456439.patch.76a7fa035199@nixpkgs.nixlore.dev>
References: <456439@nixpkgs.nixlore.dev> <456439.patch.76a7fa035199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456439#discussion_r2469485427
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -356,10 +351,8 @@ mapAliases {
>    python-lz4 = throw "'python-lz4' has been renamed to/replaced by 'lz4'" lz4; # Converted to throw 2025-10-28
>    python_magic = throw "'python_magic' has been renamed to/replaced by 'python-magic'" python-magic; # Converted to throw 2025-10-28
>    python_mimeparse = throw "'python_mimeparse' has been renamed to/replaced by 'python-mimeparse'" python-mimeparse; # Converted to throw 2025-10-28
> -  python-Levenshtein = levenshtein;
>    python-simple-hipchat = throw "'python-simple-hipchat' has been removed because it was broken and unmaintained"; # added 2025-08-26
>    python-subunit = throw "'python-subunit' has been renamed to/replaced by 'subunit'" subunit; # Converted to throw 2025-10-28
> -  python-wifi = throw "python-wifi does not support Python3";

Let's add a date before automation kicks in.
