From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: 3.2.10 -> 3.2.11
Date: Tue, 16 Dec 2025 21:15:43 +0000
Message-ID: <468782.rc2624763367@nixpkgs.nixlore.dev>
In-Reply-To: <468782.rc2624757718@nixpkgs.nixlore.dev>
References: <468782@nixpkgs.nixlore.dev> <468782.rc2624757718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468782#discussion_r2624763367
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/r2/r2modman/package.nix b/pkgs/by-name/r2/r2modman/package.nix
> @@ -1,73 +1,65 @@
> [...]
>      dart-sass
> -    fixup-yarn-lock
> -    nodejs
>      makeWrapper
> -    copyDesktopItems
> +    nodejs
> +    yarn-berry
> +    #yarn-berry.yarnBerryConfigHook

Ah my mistake, going to fix it. I thought it worked without it :)
