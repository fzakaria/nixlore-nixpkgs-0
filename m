From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pythonRelaxBuildSystemHook: init
Date: Thu, 19 Nov 2026 15:39:20 +0000
Message-ID: <590048.rc4631069598@nixpkgs.nixlore.dev>
In-Reply-To: <590048.rc4621349964@nixpkgs.nixlore.dev>
References: <590048@nixpkgs.nixlore.dev> <590048.rc4621349964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590048#discussion_r4631069598
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -414,6 +414,17 @@ in
>      } ./python-recompile-bytecode-hook.sh
>    ) { };
>  
> +  pythonRelaxBuildsHook = callPackage (

Renamed, thanks.
