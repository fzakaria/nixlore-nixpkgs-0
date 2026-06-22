From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartgit: 24.1.5 -> 26.1.038
Date: Mon, 22 Jun 2026 03:15:41 +0000
Message-ID: <533558.rc3449604227@nixpkgs.nixlore.dev>
In-Reply-To: <533558.patch.e63956b77f1c@nixpkgs.nixlore.dev>
References: <533558@nixpkgs.nixlore.dev> <533558.patch.e63956b77f1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533558#discussion_r3449604227
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smartgit/package.nix b/pkgs/by-name/sm/smartgit/package.nix
> @@ -16,13 +16,13 @@ let
> [...]
>  
>    src = fetchurl {
> -    url = "https://www.syntevo.com/downloads/smartgit/smartgit-linux-${
> +    url = "https://download.smartgit.dev/smartgit/smartgit-${
>        builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
> -    }.tar.gz";
> -    hash = "sha256-YqueTbwA9KcXEJG5TeWkPzzNyAnnJQ1+VQYsqZKS2/I=";
> +    }-linux-amd64.tar.gz";

Looks like upstream have a `-no-git-linux-amd64.tar.gz` version that doesn't come with git, maybe it's better.
