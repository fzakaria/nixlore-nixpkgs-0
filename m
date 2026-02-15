From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvmPackages.graalvm-ce: use pkgsStatic.zlib
Date: Sun, 15 Feb 2026 11:45:16 +0000
Message-ID: <490632.rc2809098632@nixpkgs.nixlore.dev>
In-Reply-To: <490632.patch.59af7d9f0cec@nixpkgs.nixlore.dev>
References: <490632@nixpkgs.nixlore.dev> <490632.patch.59af7d9f0cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490632#discussion_r2809098632
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
> @@ -129,7 +129,7 @@ let
>  
>        propagatedBuildInputs = [
>          setJavaClassPath
> -        zlib
> +        pkgsStatic.zlib

It seems that despite using static `zlib` they propagated the regular one. I'm not sure if we want to change that.
