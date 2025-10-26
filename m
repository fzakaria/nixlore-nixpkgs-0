From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.36.04 -> 6.38.00
Date: Sun, 26 Oct 2025 17:34:17 +0000
Message-ID: <454678.rc2463934656@nixpkgs.nixlore.dev>
In-Reply-To: <454678.rc2463856841@nixpkgs.nixlore.dev>
References: <454678@nixpkgs.nixlore.dev> <454678.rc2463856841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454678#discussion_r2463934656
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
> @@ -170,7 +152,7 @@ stdenv.mkDerivation rec {
>      "-Dfitsio=OFF"
>      "-Dmathmore=ON"
>      "-Dsqlite=OFF"
> -    "-Dtmva-pymva=OFF"
> +    "-Dthisroot_scripts=OFF"

> You did not remove source command from the setup-hook.sh

Oh, okay thanks I'll also change that!
 
> For writing things down, is there are deprecation message printed somewhere?

Not yet. We are not that close the release yet. But that's a good point! I'll propose something for the ROOT release notes that can be linked from here.
