From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmix: split outputs everywhere
Date: Sat, 02 May 2026 08:25:24 +0000
Message-ID: <515645.rc3176386068@nixpkgs.nixlore.dev>
In-Reply-To: <515645.patch.9fc8a5c02d55@nixpkgs.nixlore.dev>
References: <515645@nixpkgs.nixlore.dev> <515645.patch.9fc8a5c02d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515645#discussion_r3176386068
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pm/pmix/package.nix b/pkgs/by-name/pm/pmix/package.nix
> @@ -30,7 +30,10 @@ stdenv.mkDerivation (finalAttrs: {
>      fetchSubmodules = true;
>    };
>  
> -  outputs = [ "out" ] ++ lib.optionals stdenv.hostPlatform.isLinux [ "dev" ];
> +  outputs = [

That is great if we can drop this now on Darwin. I assume that this fixes OpenMPI now?
