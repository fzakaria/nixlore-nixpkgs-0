From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: explain more accurately passthru.updateScript & r-ryantm
Date: Sun, 17 May 2026 12:33:29 +0000
Message-ID: <502056.rc3254631674@nixpkgs.nixlore.dev>
In-Reply-To: <502056.rc3254617381@nixpkgs.nixlore.dev>
References: <502056@nixpkgs.nixlore.dev> <502056.rc3254617381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502056#discussion_r3254631674
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -906,10 +906,14 @@ stdenv.mkDerivation {
>  ## Automatic package updates
>  [automatic-package-updates]: #automatic-package-updates
>  
> -Nixpkgs periodically tries to update all packages that have a `passthru.updateScript` attribute.
> +The [community bot `r-ryantm`](https://nix-community.org/update-bot/), periodically tries to update all packages in Nixpkgs.

> > periodically
> 
> do we know the delay between two checks for one package ?

I guess it is not declared as that depends on the time it takes to check for new versions of new packages, and the time it takes to build the new packages etc - depends on the load on r-ryantm's servers etc..
