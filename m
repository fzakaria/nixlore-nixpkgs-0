From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipcat: fix build
Date: Wed, 27 Aug 2025 08:07:39 +0000
Message-ID: <437042.rc2303206128@nixpkgs.nixlore.dev>
In-Reply-To: <437042.rc2302208368@nixpkgs.nixlore.dev>
References: <437042@nixpkgs.nixlore.dev> <437042.rc2302208368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437042#discussion_r2303206128
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clipcat/package.nix b/pkgs/by-name/cl/clipcat/package.nix
> @@ -20,6 +20,8 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoHash = "sha256-UA+NTtZ2qffUPUmvCidnTHwFzD3WOPTlxHR2e2vKwPQ=";
>  
> +  patches = [ ./dummy.patch ];

Done.
