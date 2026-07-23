From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fwts: 25.09.00 -> 26.07.00, remove kernel module, remove pcre
Date: Thu, 23 Jul 2026 12:25:05 +0000
Message-ID: <505060.rc3638042943@nixpkgs.nixlore.dev>
In-Reply-To: <505060.patch.7f5c1b254d4f@nixpkgs.nixlore.dev>
References: <505060@nixpkgs.nixlore.dev> <505060.patch.7f5c1b254d4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505060#discussion_r3638042943
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fwts/default.nix b/pkgs/os-specific/linux/fwts/default.nix
> @@ -19,15 +18,15 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "fwts";
> -  version = "25.09.00";
> +  version = "26.05.00";
>  
>    src = fetchzip {

does this actually need to be a `fetchzip` or can we `fetchFromGitHub` like we do everywhere else?
