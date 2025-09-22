From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencollada: homogenize and patch for cmake4
Date: Mon, 22 Sep 2025 21:51:54 +0000
Message-ID: <445329.rc2370382998@nixpkgs.nixlore.dev>
In-Reply-To: <445329.patch.8a6e27161801@nixpkgs.nixlore.dev>
References: <445329@nixpkgs.nixlore.dev> <445329.patch.8a6e27161801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445329#discussion_r2370382998
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencollada/package.nix b/pkgs/by-name/op/opencollada/package.nix
> @@ -20,13 +21,28 @@ stdenv.mkDerivation rec {
>      sha256 = "1ym16fxx9qhf952vva71sdzgbm7ifis0h1n5fj1bfdj8zvvkbw5w";
>    };
>  
> -  patches = [
> -    ./pcre.patch

this patch file is no longer referenced and should be deleted
