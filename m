From: "auscyber" <auscyber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karabiner-elements: fix notarisation
Date: Sat, 20 Sep 2025 23:04:45 +0000
Message-ID: <444622.rc2365863656@nixpkgs.nixlore.dev>
In-Reply-To: <444622.rc2365674122@nixpkgs.nixlore.dev>
References: <444622@nixpkgs.nixlore.dev> <444622.rc2365674122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444622#discussion_r2365863656
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karabiner-elements/package.nix b/pkgs/by-name/ka/karabiner-elements/package.nix
> @@ -40,6 +40,11 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    sourceRoot = ".";
>  
> +  fixupPhase = ''

if i dont overwrite fixupPhase i will have to turn on dontFixup because notarizatiom breaks otherwise
