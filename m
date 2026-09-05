From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libertine: use installFonts
Date: Sat, 05 Sep 2026 23:25:19 +0000
Message-ID: <560340.rc3942380371@nixpkgs.nixlore.dev>
In-Reply-To: <560340.rc3942267387@nixpkgs.nixlore.dev>
References: <560340@nixpkgs.nixlore.dev> <560340.rc3942267387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560340#discussion_r3942380371
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libertine/package.nix b/pkgs/by-name/li/libertine/package.nix
> @@ -40,14 +45,12 @@ stdenv.mkDerivation {
> [...]
> -    runHook postInstall
> +  postInstall = ''
> +    installFont otf $out/share/fonts/opentype/public
> +    installFont ttf $out/share/fonts/truetype/public
> +    installFont pfb $out/share/fonts/type1/public
> +    installFont enc $out/share/texmf/fonts/enc
> +    installFont map $out/share/texmf/fonts/map
>    '';

i see
