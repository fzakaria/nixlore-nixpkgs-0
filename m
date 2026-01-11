From: "IdaCryze" <IdaCryze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xemu: Fix Gnome app wrapper
Date: Sun, 11 Jan 2026 13:06:27 +0000
Message-ID: <479011.rc2679527125@nixpkgs.nixlore.dev>
In-Reply-To: <479011.rc2679515634@nixpkgs.nixlore.dev>
References: <479011@nixpkgs.nixlore.dev> <479011.rc2679515634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479011#discussion_r2679527125
X-GitHub-Login: IdaCryze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xemu/package.nix b/pkgs/by-name/xe/xemu/package.nix
> @@ -99,6 +99,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix SDL_VULKAN_LIBRARY : "${vulkan-loader}/lib/libvulkan.so"
> +    )
> +  '';
> +

I messed up the commit message, I am working on fixing it.
