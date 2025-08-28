From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] serve: init at 14.2.4, dokieli: nodePackages.serve -> serve
Date: Thu, 28 Aug 2025 01:46:12 +0000
Message-ID: <437493.rc2305893952@nixpkgs.nixlore.dev>
In-Reply-To: <437493.rc2304802047@nixpkgs.nixlore.dev>
References: <437493@nixpkgs.nixlore.dev> <437493.rc2304802047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437493#discussion_r2305893952
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serve/package.nix b/pkgs/by-name/se/serve/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  lib,
> +  makeWrapper,
> +  nodejs,
> +  pnpm,
> +  stdenvNoCC,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {

> Does this make sense? We have a pnpm project after all.

Yes, they're mostly compatible.

> Also it seems that `npm prune` takes forever to run, so this probably not a good idea.

If that means we reduce the output size, that's great.
