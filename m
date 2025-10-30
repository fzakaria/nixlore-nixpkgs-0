From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-nextest: Avoid usdt on macos entirely
Date: Thu, 30 Oct 2025 16:37:46 +0000
Message-ID: <456256.rc2478798207@nixpkgs.nixlore.dev>
In-Reply-To: <456256.rc2474422144@nixpkgs.nixlore.dev>
References: <456256@nixpkgs.nixlore.dev> <456256.rc2474422144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456256#discussion_r2478798207
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-nextest/package.nix b/pkgs/by-name/ca/cargo-nextest/package.nix
> @@ -16,6 +17,10 @@ rustPlatform.buildRustPackage rec {
>      hash = "sha256-DY/FNtlNQg9Ym6PKo6UqSuWzGC3cDhbNU6MKTDxIaU4=";
>    };
>  
> +  patches = lib.optionals stdenv.isDarwin [

Thanks, will add.
