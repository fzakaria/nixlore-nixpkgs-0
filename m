From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xyce: support aarch64-linux, aarch64-darwin
Date: Sat, 22 Aug 2026 16:34:06 +0000
Message-ID: <478061.rc3836485328@nixpkgs.nixlore.dev>
In-Reply-To: <478061.rc3832969057@nixpkgs.nixlore.dev>
References: <478061@nixpkgs.nixlore.dev> <478061.rc3832969057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478061#discussion_r3836485328
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xy/xyce/package.nix b/pkgs/by-name/xy/xyce/package.nix
> @@ -61,16 +71,19 @@ let
> [...]
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "xyce";
>    inherit version;
>  
> +  inherit xyce_src;
> +  inherit regression_src;
> +

That does work.
