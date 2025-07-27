From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webfontkitgenerator: 1.2.0 -> 1.3.0
Date: Sun, 27 Jul 2025 09:20:20 +0000
Message-ID: <428595.rc2233880824@nixpkgs.nixlore.dev>
In-Reply-To: <428595.patch.6734b696a580@nixpkgs.nixlore.dev>
References: <428595@nixpkgs.nixlore.dev> <428595.patch.6734b696a580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428595#discussion_r2233880824
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webfontkitgenerator/package.nix b/pkgs/by-name/we/webfontkitgenerator/package.nix
> @@ -69,9 +69,11 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    meta = with lib; {
> -    description = "Webfont Kit Generator is a simple utility that allows you to generate woff, woff2 and the necessary CSS boilerplate from non-web font formats (otf & ttf)";
> +    description = "Create @font-face kits easily";
> +    longDescription = "Webfont Bundler is a simple utility that allows you to generate woff, woff2 and the necessary CSS boilerplate from non-web font formats (otf and ttf).";
> +    changelog = "https://github.com/rafaelmardojai/webfont-kit-generator/releases/tag/${finalAttrs.version}";
>      mainProgram = "webfontkitgenerator";

Double checked upstream, and indeed it seems like the binary name did not change; that's somewhat confusing but we'll just have to live with it
