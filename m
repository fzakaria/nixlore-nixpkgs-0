From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-alloy: use finalAttrs
Date: Wed, 19 Nov 2025 20:23:48 +0000
Message-ID: <463266.rc2543448558@nixpkgs.nixlore.dev>
In-Reply-To: <463266.patch.cbbc1254e117@nixpkgs.nixlore.dev>
References: <463266@nixpkgs.nixlore.dev> <463266.patch.cbbc1254e117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463266#discussion_r2543448558
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
> @@ -69,25 +69,25 @@ buildGoModule rec {
> [...]
> -    patchShebangs node_modules/
> +      patchShebangs node_modules/
>  
> -    yarn --offline build
> +      yarn --offline build
>  
> -    popd
> +      popd

This is an error.
