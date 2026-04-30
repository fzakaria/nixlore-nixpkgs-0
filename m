From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.elpi: 3.6.2 -> 3.7.1
Date: Thu, 30 Apr 2026 09:21:39 +0000
Message-ID: <515012.rc3166908188@nixpkgs.nixlore.dev>
In-Reply-To: <515012.rc3166882592@nixpkgs.nixlore.dev>
References: <515012@nixpkgs.nixlore.dev> <515012.rc3166882592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515012#discussion_r3166908188
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/elpi/default.nix b/pkgs/development/ocaml-modules/elpi/default.nix
> @@ -34,6 +34,7 @@ in
>  
>  let
>    fetched = coqPackages.metaFetch {
> +    release."3.7.1".sha256 = "sha256-AQn0T9bAj17tAcVZdl3PTj4ri0fCXQJvAVN1dFn19GY=";

I'll let you do that during your treewide sweep, will be easier.
