From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.11] microsoft-edge: 148.0.3967.54 -> 148.0.3967.70
Date: Sun, 24 May 2026 05:28:50 +0000
Message-ID: <523541.rc3293946818@nixpkgs.nixlore.dev>
In-Reply-To: <523541.patch.290803197500@nixpkgs.nixlore.dev>
References: <523541@nixpkgs.nixlore.dev> <523541.patch.290803197500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523541#discussion_r3293946818
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msedgedriver/package.nix b/pkgs/by-name/ms/msedgedriver/package.nix
> @@ -11,10 +11,11 @@
>  
>  stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "msedgedriver";
> -  version = "148.0.3967.54";
> +  version = "148.0.3967.70";
> +

That extra blank line was missed in https://github.com/NixOS/nixpkgs/pull/519533.
