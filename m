From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: simplify arguments & explain --shared & --static
Date: Sun, 15 Feb 2026 16:27:12 +0000
Message-ID: <490608.rc2809673495@nixpkgs.nixlore.dev>
In-Reply-To: <490608.rc2809380274@nixpkgs.nixlore.dev>
References: <490608@nixpkgs.nixlore.dev> <490608.rc2809380274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490608#discussion_r2809673495
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
> @@ -129,7 +132,7 @@ let
>  
>        propagatedBuildInputs = [
>          setJavaClassPath
> -        zlib
> +        zlib'

We can use `disallowedReferences` to guard against that.
