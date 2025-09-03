From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] treewide: remove stringy licenses
Date: Wed, 03 Sep 2025 22:02:29 +0000
Message-ID: <439982.rc2320323704@nixpkgs.nixlore.dev>
In-Reply-To: <439982.patch.67af2b0ab3c2@nixpkgs.nixlore.dev>
References: <439982@nixpkgs.nixlore.dev> <439982.patch.67af2b0ab3c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439982#discussion_r2320323704
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/haskell/setBuildTarget/default.nix b/pkgs/test/haskell/setBuildTarget/default.nix
> @@ -15,7 +15,7 @@ let
>        isLibrary = false;
>        isExecutable = true;
>        executableHaskellDepends = [ base ];
> -      license = "unknown";
> +      license = pkgs.lib.licenses.free;

Should be `mit`, inherited from Nixpkgs.
