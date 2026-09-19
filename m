From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: fix various metadata urls
Date: Sat, 19 Sep 2026 12:14:00 +0000
Message-ID: <564898.rc4053143206@nixpkgs.nixlore.dev>
In-Reply-To: <564898.patch.c0e04db029ca@nixpkgs.nixlore.dev>
References: <564898@nixpkgs.nixlore.dev> <564898.patch.c0e04db029ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564898#discussion_r4053143206
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/ec2stepshell/package.nix b/pkgs/by-name/ec/ec2stepshell/package.nix
> @@ -4,6 +4,9 @@
>    fetchFromGitHub,
>  }:
>  
> +let
> +  rev = "ab1298fa7f2650de711e86e870a693dcce0e1935";
> +in

i dont think this need a `let`-`in`, could be `finalAttrs.src.rev`. TBH, the changelog does not seems very qualitative
