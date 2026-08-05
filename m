From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ark: init wrapper
Date: Wed, 05 Aug 2026 08:39:58 +0000
Message-ID: <471079.rc3719161074@nixpkgs.nixlore.dev>
In-Reply-To: <471079.patch.9ce48289ad16@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev> <471079.patch.9ce48289ad16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079#discussion_r3719161074
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/ark/wrapper.nix b/pkgs/by-name/ar/ark/wrapper.nix
> @@ -0,0 +1,71 @@
> [...]
> +  lib,
> +  runCommand,
> +  R,
> +  ark,
> +  jq,
> +  makeWrapper,
> +  rPackages,
> +  recommendedPackages ? with rPackages; [

This looks like it's duplicated from 

https://github.com/NixOS/nixpkgs/blob/570fc113ed99c14760c842c52990f97d8ae777e5/pkgs/top-level/all-packages.nix#L7116-L7132

which doesn't seem like a good idea
