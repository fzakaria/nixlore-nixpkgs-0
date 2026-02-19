From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-mcp: 2.9.1 -> 2.11.0
Date: Thu, 19 Feb 2026 21:30:07 +0000
Message-ID: <492171.rc2830260707@nixpkgs.nixlore.dev>
In-Reply-To: <492171.rc2830091261@nixpkgs.nixlore.dev>
References: <492171@nixpkgs.nixlore.dev> <492171.rc2830091261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492171#discussion_r2830260707
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo-mcp/package.nix b/pkgs/by-name/fo/forgejo-mcp/package.nix
> @@ -26,6 +26,11 @@ buildGoModule (finalAttrs: {
>  
>    passthru.updateScript = nix-update-script { };
>  
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +

You think i should set `__darwinAllowLocalNetworking` in a new commit or put all changes icluding the bump in a single commit?
