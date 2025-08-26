From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipcat: fix build
Date: Tue, 26 Aug 2025 21:43:33 +0000
Message-ID: <437042.rc2302208368@nixpkgs.nixlore.dev>
In-Reply-To: <437042.patch.6d1db4e3fc93@nixpkgs.nixlore.dev>
References: <437042@nixpkgs.nixlore.dev> <437042.patch.6d1db4e3fc93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437042#discussion_r2302208368
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clipcat/package.nix b/pkgs/by-name/cl/clipcat/package.nix
> @@ -20,6 +20,8 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoHash = "sha256-UA+NTtZ2qffUPUmvCidnTHwFzD3WOPTlxHR2e2vKwPQ=";
>  
> +  patches = [ ./dummy.patch ];

Would be helpful to add a note explaining the purpose of the patch so that it can get cleaned up.
