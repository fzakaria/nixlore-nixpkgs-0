From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shopify-cli: build from source
Date: Thu, 04 Dec 2025 20:15:02 +0000
Message-ID: <463880.rc2590438026@nixpkgs.nixlore.dev>
In-Reply-To: <463880.rc2590434375@nixpkgs.nixlore.dev>
References: <463880@nixpkgs.nixlore.dev> <463880.rc2590434375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463880#discussion_r2590438026
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shopify-cli/package.nix b/pkgs/by-name/sh/shopify-cli/package.nix
> @@ -1,31 +1,79 @@
> [...]
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
>    meta = {
> -    platforms = lib.platforms.all;

Isn't unix the default?
