From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Mon, 04 Aug 2025 10:28:33 +0000
Message-ID: <430180.rc2251072540@nixpkgs.nixlore.dev>
In-Reply-To: <430180@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2251072540
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pb/pbrt/package.nix b/pkgs/by-name/pb/pbrt/package.nix
> @@ -34,7 +34,7 @@ stdenv.mkDerivation {
>  
>    meta = with lib; {
>      homepage = "https://pbrt.org/";
> -    description = "Renderer described in the third edition of the book 'Physically Based Rendering: From Theory To Implementation'";
> +    description = "Renderer described in the third edition of the book 'Physically Based Rendering: From Theory To Implementation";

This seems wrong.
