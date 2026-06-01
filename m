From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] polyml: drop old versions, migrate to by-name and various fixes.
Date: Mon, 01 Jun 2026 10:54:47 +0000
Message-ID: <509550.rc3333553486@nixpkgs.nixlore.dev>
In-Reply-To: <509550.rc3333462549@nixpkgs.nixlore.dev>
References: <509550@nixpkgs.nixlore.dev> <509550.rc3333462549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509550#discussion_r3333553486
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4849,10 +4849,6 @@ with pkgs;
>    php85Extensions = recurseIntoAttrs php85.extensions;
>    php85Packages = recurseIntoAttrs php85.packages;
>  
> -  polyml = callPackage ../development/compilers/polyml { };
> -  polyml56 = callPackage ../development/compilers/polyml/5.6.nix { };
> -  polyml57 = callPackage ../development/compilers/polyml/5.7.nix { };

Oops, sorry, should be fixed now
