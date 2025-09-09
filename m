From: "glasgow-haskell-omelette" <glasgow-haskell-omelette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: 0.5.0-rc.6 -> 0.5.0-rc.7
Date: Tue, 09 Sep 2025 04:35:24 +0000
Message-ID: <440963.rc2331984970@nixpkgs.nixlore.dev>
In-Reply-To: <440963.patch.b6fb3450ea19@nixpkgs.nixlore.dev>
References: <440963@nixpkgs.nixlore.dev> <440963.patch.b6fb3450ea19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440963#discussion_r2331984970
X-GitHub-Login: glasgow-haskell-omelette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-continuwuity/package.nix b/pkgs/by-name/ma/matrix-continuwuity/package.nix
> @@ -84,6 +147,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    ]

same thing. you are mixing different jemallocs and different ways of including jemalloc, and also causing rebuilds if enableJemalloc is changed. this seems pointless at best
