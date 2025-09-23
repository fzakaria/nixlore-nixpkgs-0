From: "eetwas" <eetwas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencollada: homogenize and patch for cmake4
Date: Tue, 23 Sep 2025 06:16:52 +0000
Message-ID: <445329.rc2371269958@nixpkgs.nixlore.dev>
In-Reply-To: <445329.rc2370382998@nixpkgs.nixlore.dev>
References: <445329@nixpkgs.nixlore.dev> <445329.rc2370382998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445329#discussion_r2371269958
X-GitHub-Login: eetwas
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

true, forgot that
I deleted the file.
