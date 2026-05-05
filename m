From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boost191: init at 1.91.0
Date: Tue, 05 May 2026 21:26:51 +0000
Message-ID: <517008.rc3191674632@nixpkgs.nixlore.dev>
In-Reply-To: <517008.patch.424025f2dba9@nixpkgs.nixlore.dev>
References: <517008@nixpkgs.nixlore.dev> <517008.patch.424025f2dba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517008#discussion_r3191674632
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -161,7 +162,7 @@ in
>  stdenv.mkDerivation {
>    pname = "boost";
>  
> -  inherit src version;
> +  inherit src version strictDeps;

We should do a PR to staging and turn this on per default after this PR got merged.
