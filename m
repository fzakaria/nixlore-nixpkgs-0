From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode-desktop: init at 1.1.41
Date: Mon, 12 Jan 2026 17:56:46 +0000
Message-ID: <479132.rc2683307645@nixpkgs.nixlore.dev>
In-Reply-To: <479132.r3651952994@nixpkgs.nixlore.dev>
References: <479132@nixpkgs.nixlore.dev> <479132.r3651952994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479132#discussion_r2683307645
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -35,24 +36,20 @@ let
> [...]
> +    strictDeps = true;
>  
>      dontConfigure = true;
>  
>      buildPhase = ''
>        runHook preBuild
>  
> -      export BUN_INSTALL_CACHE_DIR=$(mktemp -d)

Did you check that the node_modules hash is stable when removing this?
