From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spirv-tools: split outputs
Date: Wed, 07 Jan 2026 01:32:13 +0000
Message-ID: <477431.rc2666779542@nixpkgs.nixlore.dev>
In-Reply-To: <477431.patch.fc198f842e19@nixpkgs.nixlore.dev>
References: <477431@nixpkgs.nixlore.dev> <477431.patch.fc198f842e19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477431#discussion_r2666779542
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spirv-tools/package.nix b/pkgs/by-name/sp/spirv-tools/package.nix
> @@ -18,38 +18,33 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-H+t7ZH4SB+XgWTLj9XaJWZwAWk8M2QeC98Zi5ay8PBc=";
>    };
>  
> +  patches = [
> +    # https://github.com/KhronosGroup/SPIRV-Tools/pull/6483
> +    ./0001-Fix-generated-pkg-config-modules-with-absolute-insta.patch

I'm not super up on nixpkgs best practices, but should this be a `fetchPatch` expression targeting that PR?
