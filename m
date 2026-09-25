From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpaste: Configure update script
Date: Fri, 25 Sep 2026 17:16:12 +0000
Message-ID: <563510.rc4106914123@nixpkgs.nixlore.dev>
In-Reply-To: <563510.patch.8351205c92cb@nixpkgs.nixlore.dev>
References: <563510@nixpkgs.nixlore.dev> <563510.patch.8351205c92cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563510#discussion_r4106914123
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpaste/package.nix b/pkgs/by-name/gp/gpaste/package.nix
> @@ -20,17 +21,15 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "gpaste";
> -  version = "45.5";
> +  version = "50.10";
>  
> -  src = fetchurl {

I prefer using the upstream provided source.
