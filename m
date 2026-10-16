From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Fri, 16 Oct 2026 21:47:43 +0000
Message-ID: <569770.rc4299670011@nixpkgs.nixlore.dev>
In-Reply-To: <569770.patch.7d2433b44fed@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.patch.7d2433b44fed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4299670011
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -77,7 +84,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    configurePhase = ''
>      runHook preConfigure
>  
> -    cp -R ${finalAttrs.node_modules}/. .
> +    cp -R "$node_modules"/. .

This change will break with __structuredAttrs
