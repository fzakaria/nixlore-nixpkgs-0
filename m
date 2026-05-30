From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] minizip-ng{-compat}: split compat, fixup cmake options, 4.1.0 -> 4.2.1, strictDeps, add kuflierl as maintainer
Date: Sat, 30 May 2026 22:18:29 +0000
Message-ID: <506086.rc3329395558@nixpkgs.nixlore.dev>
In-Reply-To: <506086.rc3329095444@nixpkgs.nixlore.dev>
References: <506086@nixpkgs.nixlore.dev> <506086.rc3329095444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506086#discussion_r3329395558
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minizip-ng/package.nix b/pkgs/by-name/mi/minizip-ng/package.nix
> @@ -52,28 +54,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  '';
> -
>    doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
>    nativeCheckInputs = [ gtest ];
>    enableParallelChecking = false;
>  
> +  strictDeps = true;
> +  __structuredAttrs = true;

Sure, i see your point. Will need to redo the commit
