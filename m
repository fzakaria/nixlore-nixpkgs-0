From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: 0.5.9 -> 0.5.10
Date: Sun, 21 Jun 2026 08:38:14 +0000
Message-ID: <533664.rc3448140155@nixpkgs.nixlore.dev>
In-Reply-To: <533664.rc3448100722@nixpkgs.nixlore.dev>
References: <533664@nixpkgs.nixlore.dev> <533664.rc3448100722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533664#discussion_r3448140155
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-continuwuity/package.nix b/pkgs/by-name/ma/matrix-continuwuity/package.nix
> @@ -38,17 +38,17 @@ let
>  in
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "matrix-continuwuity";
> -  version = "0.5.9";
> +  version = "0.5.10";

This was only related of the upstream in-flake dev build. We don't need to use this tag, as this will only cause confusion.
