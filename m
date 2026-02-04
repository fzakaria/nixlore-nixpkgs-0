From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vc4-newlib: set pname and version
Date: Wed, 04 Feb 2026 20:59:19 +0000
Message-ID: <486734.rc2765953228@nixpkgs.nixlore.dev>
In-Reply-To: <486734.rc2765579186@nixpkgs.nixlore.dev>
References: <486734@nixpkgs.nixlore.dev> <486734.rc2765579186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486734#discussion_r2765953228
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/vc4/newlib.nix b/pkgs/development/misc/vc4/newlib.nix
> @@ -9,7 +9,9 @@
>  }:
>  
>  stdenvNoLibc.mkDerivation {
> -  name = "newlib";
> +  pname = "vc4-newlib";
> +  version = "0-unstable-01-08";

How do i missed that :sob:
