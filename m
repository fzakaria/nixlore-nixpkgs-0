From: "jolars" <jolars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snakefmt: 0.11.0 -> 0.11.2
Date: Tue, 30 Sep 2025 11:55:23 +0000
Message-ID: <446248.rc2391116045@nixpkgs.nixlore.dev>
In-Reply-To: <446248.rc2391112601@nixpkgs.nixlore.dev>
References: <446248@nixpkgs.nixlore.dev> <446248.rc2391112601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446248#discussion_r2391116045
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snakefmt/package.nix b/pkgs/by-name/sn/snakefmt/package.nix
> @@ -27,7 +27,10 @@ python3.pkgs.buildPythonApplication rec {
>      toml
>    ];
>  
> -  pythonRelaxDeps = [ "black" ];
> +  pythonRelaxDeps = [
> +    "black"
> +    "click"

Wait, nevermind, I see now.
