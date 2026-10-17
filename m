From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nzbhydra2: 8.9.0 -> 9.1.1
Date: Sat, 17 Oct 2026 00:41:01 +0000
Message-ID: <574030.rc4300532436@nixpkgs.nixlore.dev>
In-Reply-To: <574030.patch.327474cf0b7d@nixpkgs.nixlore.dev>
References: <574030@nixpkgs.nixlore.dev> <574030.patch.327474cf0b7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574030#discussion_r4300532436
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nz/nzbhydra2/package.nix b/pkgs/by-name/nz/nzbhydra2/package.nix
> @@ -65,12 +90,19 @@ maven.buildMavenPackage rec {
> [...]
>      runHook preInstall
>  
> -    install -d -m 755 "$out/lib/${pname}/lib"
> -    cp -rt "$out/lib/${pname}/lib" core/target/*-exec.jar
> -    touch "$out/lib/${pname}/readme.md"
> +    install -d -m 755 "$out/lib/$pname/lib"
> +    cp -rt "$out/lib/$pname/lib" core/target/*-exec.jar
> +    touch "$out/lib/$pname/readme.md"

pname is supposed to be replaced with the literal string
