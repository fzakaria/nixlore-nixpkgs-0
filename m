From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: use packaged udis86, udis86: update
Date: Wed, 15 Jul 2026 21:40:54 +0000
Message-ID: <542362.rc3590920606@nixpkgs.nixlore.dev>
In-Reply-To: <542362.patch.5b84325468c4@nixpkgs.nixlore.dev>
References: <542362@nixpkgs.nixlore.dev> <542362.patch.5b84325468c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542362#discussion_r3590920606
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udis86/package.nix b/pkgs/by-name/ud/udis86/package.nix
> @@ -2,30 +2,21 @@
> [...]
>  stdenv.mkDerivation {
>    pname = "udis86";
> -  version = "unstable-2014-12-25";
> +  version = "1.7.2-unstable-2022-10-13";
>  
>    src = fetchFromGitHub {
> -    owner = "vmt";
> +    owner = "canihavesomecoffee";

question (non-blocking): Just curious where decision came from for this particular fork? https://github.com/vmt/udis86/forks?include=active&page=1&period=&sort_by=stargazer_counts is it just because it was most recently updated out of the popular forks?
