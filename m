From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmix: split outputs everywhere
Date: Sat, 02 May 2026 10:01:43 +0000
Message-ID: <515645.rc3176479328@nixpkgs.nixlore.dev>
In-Reply-To: <515645.rc3176386068@nixpkgs.nixlore.dev>
References: <515645@nixpkgs.nixlore.dev> <515645.rc3176386068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515645#discussion_r3176479328
X-GitHub-Login: wegank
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

Yeah, exactly.
