From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission_4: build web UI from source
Date: Thu, 26 Nov 2026 00:02:08 +0000
Message-ID: <593345.rc4702337469@nixpkgs.nixlore.dev>
In-Reply-To: <593345.patch.18aa57eac521@nixpkgs.nixlore.dev>
References: <593345@nixpkgs.nixlore.dev> <593345.patch.18aa57eac521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593345#discussion_r4702337469
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/transmission_4/package.nix b/pkgs/by-name/tr/transmission_4/package.nix
> @@ -214,6 +236,13 @@ stdenv.mkDerivation (finalAttrs: {
>        makeWrapper $out/Applications/Transmission.app/Contents/MacOS/Transmission $out/bin/transmission-mac
>      '';
>  
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--subpackage"

https://github.com/Mic92/nix-update#subpackages mentions you would need to add all subpackages to passthru?
