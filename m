From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmysofa: enable tests
Date: Sat, 05 Sep 2026 18:59:56 +0000
Message-ID: <560238.rc3941719792@nixpkgs.nixlore.dev>
In-Reply-To: <560238.rc3941594936@nixpkgs.nixlore.dev>
References: <560238@nixpkgs.nixlore.dev> <560238.rc3941594936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560238#discussion_r3941719792
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmysofa/package.nix b/pkgs/by-name/li/libmysofa/package.nix
> @@ -26,10 +28,19 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = [ zlib ];
>  
> +  nativeCheckInputs = [
> +    cunit

Oops, no it isn't! (I had meant to remove it.)
