From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man-db: create empty cache output
Date: Mon, 20 Jul 2026 09:54:17 +0000
Message-ID: <542640.rc3613398553@nixpkgs.nixlore.dev>
In-Reply-To: <542640.patch.34728245c197@nixpkgs.nixlore.dev>
References: <542640@nixpkgs.nixlore.dev> <542640.patch.34728245c197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542640#discussion_r3613398553
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/man.nix b/nixos/tests/man.nix
> @@ -7,6 +7,10 @@ let
>  
>    machineNames = map machineSafe manImplementations;
>  
> +  emptyManualPages = pkgs.runCommand "empty-man-pages" { } ''

I don't understand why would anyone set this - if you want no manual pages, why not simply set `documentation.man.man-db.enable = false;`?
