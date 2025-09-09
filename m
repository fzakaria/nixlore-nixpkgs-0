From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal2nix-unstable: 2025-06-14 -> 2025-09-06
Date: Tue, 09 Sep 2025 08:48:17 +0000
Message-ID: <441324.rc2332567139@nixpkgs.nixlore.dev>
In-Reply-To: <441324.rc2331943795@nixpkgs.nixlore.dev>
References: <441324@nixpkgs.nixlore.dev> <441324.rc2331943795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441324#discussion_r2332567139
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -500315,7 +500314,6 @@ self: {
>          text
>          yaml
>        ];
> -      doCheck = false;

Yes, changed here: https://github.com/NixOS/cabal2nix/commit/5a04e6c4f2f605f6534d412be334c6f980cf0833
