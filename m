From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rembg: 2.0.69 -> 2.0.72
Date: Wed, 14 Jan 2026 23:24:21 +0000
Message-ID: <478840.rc2692416387@nixpkgs.nixlore.dev>
In-Reply-To: <478840.patch.c2526df7d550@nixpkgs.nixlore.dev>
References: <478840@nixpkgs.nixlore.dev> <478840.patch.c2526df7d550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478840#discussion_r2692416387
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rembg/default.nix b/pkgs/development/python-modules/rembg/default.nix
> @@ -60,7 +71,7 @@ buildPythonPackage rec {
>      scipy
>      tqdm
>    ]
> -  ++ lib.optionals withCli optional-dependencies.cli;
> +  ++ lib.optionals withCli finalAttrs.passthru.optional-dependencies.cli;
>  
>    optional-dependencies = {
>      cli = [

Missing `sniffio`
