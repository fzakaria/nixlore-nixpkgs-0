From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.stan: fix build
Date: Sun, 07 Jun 2026 10:56:27 +0000
Message-ID: <528896.rc3369192271@nixpkgs.nixlore.dev>
In-Reply-To: <528896.rc3368345094@nixpkgs.nixlore.dev>
References: <528896@nixpkgs.nixlore.dev> <528896.rc3368345094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528896#discussion_r3369192271
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -168,6 +168,7 @@ with haskellLib;
>            null;
>      }
>    );
> +  extensions_0_1_1_0 = doJailbreak super.extensions_0_1_1_0;

`extensions` and `stan` bumps are in #529097.
