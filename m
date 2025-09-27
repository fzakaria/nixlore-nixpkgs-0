From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] treewide: remove stringy licenses
Date: Sat, 27 Sep 2025 13:16:46 +0000
Message-ID: <439982.rc2384163855@nixpkgs.nixlore.dev>
In-Reply-To: <439982.patch.67af2b0ab3c2@nixpkgs.nixlore.dev>
References: <439982@nixpkgs.nixlore.dev> <439982.patch.67af2b0ab3c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439982#discussion_r2384163855
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/haskell/setBuildTarget/default.nix b/pkgs/test/haskell/setBuildTarget/default.nix
> @@ -15,7 +15,7 @@ let
>        isLibrary = false;
>        isExecutable = true;
>        executableHaskellDepends = [ base ];
> -      license = "unknown";
> +      license = pkgs.lib.licenses.mit;

This doesn't match its commit message.
