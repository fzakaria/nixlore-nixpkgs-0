From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psysh: move to by-name
Date: Fri, 05 Sep 2025 12:16:33 +0000
Message-ID: <440408.rc2324938787@nixpkgs.nixlore.dev>
In-Reply-To: <440408.patch.da855a3b7834@nixpkgs.nixlore.dev>
References: <440408@nixpkgs.nixlore.dev> <440408.patch.da855a3b7834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440408#discussion_r2324938787
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -255,12 +255,11 @@ lib.makeScope pkgs.newScope (
> [...]
>        psalm = callPackage ../development/php-packages/psalm { };
> -
> -      psysh = callPackage ../development/php-packages/psysh { };
>      }
>      // lib.optionalAttrs config.allowAliases {
>        phpcbf = throw "`phpcbf` is now deprecated, use `php-codesniffer` instead which contains both `phpcs` and `phpcbf`.";
>        phpcs = throw "`phpcs` is now deprecated, use `php-codesniffer` instead which contains both `phpcs` and `phpcbf`.";
> +      psysh = throw "`php8XPackages.psysh` is now deprecated, use `psysh`";

Is there a say to make the X a dynamic here?
