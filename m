From: "thomas-zahner" <thomas-zahner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lychee: 0.22.0 -> 0.23.0
Date: Fri, 06 Mar 2026 19:20:21 +0000
Message-ID: <490484.rc2897445254@nixpkgs.nixlore.dev>
In-Reply-To: <490484.patch.323805222262@nixpkgs.nixlore.dev>
References: <490484@nixpkgs.nixlore.dev> <490484.patch.323805222262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490484#discussion_r2897445254
X-GitHub-Login: thomas-zahner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/lychee/package.nix b/pkgs/by-name/ly/lychee/package.nix
> @@ -33,17 +31,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>  
>    nativeBuildInputs = [
> -    pkg-config
>      installShellFiles
>    ];
>  
> -  buildInputs = [ openssl ];
> +  nativeCheckInputs = [ cacert ];

@philiptaron Ah that makes sense, thank you!
