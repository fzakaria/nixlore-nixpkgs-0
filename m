From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/63] COSMIC Beta
Date: Sat, 20 Sep 2025 18:28:05 +0000
Message-ID: <440950.rc2365753500@nixpkgs.nixlore.dev>
In-Reply-To: <440950.rc2365737961@nixpkgs.nixlore.dev>
References: <440950@nixpkgs.nixlore.dev> <440950.rc2365737961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440950#discussion_r2365753500
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-files/package.nix b/pkgs/by-name/co/cosmic-files/package.nix
> @@ -72,17 +68,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>      defaultCargoTestFlags="$cargoTestFlags"
>  
> -    # Some tests with the `compio` runtime expect io_uring support but that
> -    # is disabled in the Nix sandbox and the tests fail because they can't
> -    # run in the sandbox. Ideally, the `compio` crate should fallback to a
> -    # non-io_uring runtime but for some reason, that doesn't happen.
> -    cargoTestFlags="$defaultCargoTestFlags --package cosmic-files -- \

It wasn't removed. About making them into one, I am not sure about it for now
