From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resvg: split output
Date: Tue, 08 Dec 2026 09:26:00 +0000
Message-ID: <598660.rc4838558548@nixpkgs.nixlore.dev>
In-Reply-To: <598660@nixpkgs.nixlore.dev>
References: <598660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598660#discussion_r4838558548
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fuzzel/package.nix b/pkgs/by-name/fu/fuzzel/package.nix
> @@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optional enableCairo cairo
>    ++ lib.optional pngSupport libpng
>    ++ lib.optional (svgSupport && svgBackend == "librsvg") librsvg
> -  ++ lib.optional (svgSupport && svgBackend == "resvg") resvg;
> +  ++ lib.optional (svgSupport && svgBackend == "resvg") resvg.dev;

This should work without needing to specify the output.
```suggestion
  ++ lib.optional (svgSupport && svgBackend == "resvg") resvg;
```
