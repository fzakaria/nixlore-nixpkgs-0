From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_{24,25}: Fully bootstrap from source on supported platforms
Date: Thu, 21 Aug 2025 05:59:55 +0000
Message-ID: <435345.rc2289936178@nixpkgs.nixlore.dev>
In-Reply-To: <435345.patch.55e3abc8692b@nixpkgs.nixlore.dev>
References: <435345@nixpkgs.nixlore.dev> <435345.patch.55e3abc8692b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435345#discussion_r2289936178
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.17.nix b/pkgs/development/compilers/go/1.17.nix
> @@ -0,0 +1,18 @@
> +{
> +  gccgo,
> +  fetchurl,
> +  buildPackages,
> +}:
> +
> +let
> +  version = "1.17.13";

sorry for my naieve question here:

Would we not need a go 1.4 to bootstrap 1.17.13

Also, 1.4, IMHO, does not bootstrap with ARM machines. 
I am trying to learn how best do we move forward here.
I am not an expert, just a noob trying to learn :)

Thank you :)
