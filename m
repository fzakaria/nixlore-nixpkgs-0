From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: drop reference to rustc
Date: Wed, 19 Nov 2025 13:36:31 +0000
Message-ID: <462712.rc2542042901@nixpkgs.nixlore.dev>
In-Reply-To: <462712.patch.e64cbea504ab@nixpkgs.nixlore.dev>
References: <462712@nixpkgs.nixlore.dev> <462712.patch.e64cbea504ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462712#discussion_r2542042901
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-tuwunel/package.nix b/pkgs/by-name/ma/matrix-tuwunel/package.nix
> @@ -103,6 +104,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      rustPlatform.bindgenHook
>    ];
>  
> +  patches = [

Could we add a quick comment linking to this and the other PR, please?  Either here or in the patch is fine.
