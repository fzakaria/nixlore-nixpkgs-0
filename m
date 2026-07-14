From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.V8: unpin icu
Date: Tue, 14 Jul 2026 11:33:24 +0000
Message-ID: <541719.rc3578569905@nixpkgs.nixlore.dev>
In-Reply-To: <541719.patch.cfedb955d87d@nixpkgs.nixlore.dev>
References: <541719@nixpkgs.nixlore.dev> <541719.patch.cfedb955d87d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541719#discussion_r3578569905
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1122,7 +1122,9 @@ let
>      ];
>      V8 = with pkgs; [
>        nodejs-slim_22.libv8
> -      icu78 # use same icu version as in pkgs/development/web/nodejs/nodejs.nix
> +      # This should be the same icu version as the one used by nodejs

Can we put that in passthru and use it through that?
