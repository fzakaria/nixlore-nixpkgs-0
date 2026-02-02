From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: 3.10.7 -> 3.10.9
Date: Mon, 02 Feb 2026 18:42:53 +0000
Message-ID: <484614.rc2755746407@nixpkgs.nixlore.dev>
In-Reply-To: <484614.rc2755353087@nixpkgs.nixlore.dev>
References: <484614@nixpkgs.nixlore.dev> <484614.rc2755353087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484614#discussion_r2755746407
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/default.nix b/pkgs/development/compilers/dart/default.nix
> @@ -8,26 +8,44 @@
> [...]
>  
>    installPhase = ''
>      runHook preInstall
>  
> -    rm LICENSE
> -    cp -R . $out
> +    rm LICENSE README revision
> +    cp --recursive . $out

This is indeed a problem; some implementations do not support long parameters.
