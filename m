From: "silicalet" <silicalet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atomgit-cli: 0.5.0 -> 0.6.0
Date: Sun, 26 Jul 2026 07:24:30 +0000
Message-ID: <543404.rc3652001120@nixpkgs.nixlore.dev>
In-Reply-To: <543404.rc3650706359@nixpkgs.nixlore.dev>
References: <543404@nixpkgs.nixlore.dev> <543404.rc3650706359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543404#discussion_r3652001120
X-GitHub-Login: silicalet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atomgit-cli/package.nix b/pkgs/by-name/at/atomgit-cli/package.nix
> @@ -14,12 +14,12 @@ buildGoModule (finalAttrs: {
> [...]
> -  version = "0.5.0";
> +  version = "0.6.0";
>  
>    src = fetchgit {
>      url = "https://atomgit.com/hust-open-atom-club/atomgit-cli.git";
> -    rev = "11f1ff216053bf47c0a3baaed6698c9222f1ce77";
> -    hash = "sha256-ZvQ8S0f1jUfN48UE/U+JnTTrtoWYZfwhDPDBbKKLlC0=";
> +    rev = "fc5d430239fd3b420cda2fd6bb5ebe1e2e50b85d";

yes. Using the tag is more readable as well. I've updated it accordingly
