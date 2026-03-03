From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Tue, 03 Mar 2026 10:13:02 +0000
Message-ID: <495715.rc2877376321@nixpkgs.nixlore.dev>
In-Reply-To: <495715.patch.6766871eaa52@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev> <495715.patch.6766871eaa52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#discussion_r2877376321
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libre-franklin/package.nix b/pkgs/by-name/li/libre-franklin/package.nix
> @@ -15,10 +16,11 @@ stdenvNoCC.mkDerivation rec {
> [...]
>  
> +  nativeBuildInputs = [ installFonts ];
> +
>    installPhase = ''
>      runHook preInstall
>  
> -    install -m444 -Dt $out/share/fonts/opentype */OTF/*.otf
>      install -m444 -Dt $out/share/doc/${pname}-${version} README.md FONTLOG.txt

Same here regarding `$doc` output.
