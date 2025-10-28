From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python-aliases: cleanup and keep sorted
Date: Tue, 28 Oct 2025 12:56:55 +0000
Message-ID: <456439.rc2469481353@nixpkgs.nixlore.dev>
In-Reply-To: <456439.patch.76a7fa035199@nixpkgs.nixlore.dev>
References: <456439@nixpkgs.nixlore.dev> <456439.patch.76a7fa035199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456439#discussion_r2469481353
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -286,7 +282,6 @@ mapAliases {
>    postgrest-py = throw "'postgrest-py' has been renamed to/replaced by 'postgrest'" postgrest; # Converted to throw 2025-10-28
>    powerlineMemSegment = throw "'powerlineMemSegment' has been renamed to/replaced by 'powerline-mem-segment'" powerline-mem-segment; # Converted to throw 2025-10-28
>    prayer-times-calculator = throw "'prayer-times-calculator' has been renamed to/replaced by 'prayer-times-calculator-offline'" prayer-times-calculator-offline; # Converted to throw 2025-10-28
> -  premailer = throw "premailer was removed, as it is not compatible with lxml>4.9.4.";

Needs to have a date added.
