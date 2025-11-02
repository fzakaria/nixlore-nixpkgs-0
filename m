From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urserver: add support for aarch64-linux
Date: Sun, 02 Nov 2025 13:41:09 +0000
Message-ID: <453843.rc2484820355@nixpkgs.nixlore.dev>
In-Reply-To: <453843.rc2477917205@nixpkgs.nixlore.dev>
References: <453843@nixpkgs.nixlore.dev> <453843.rc2477917205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453843#discussion_r2484820355
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ur/urserver/package.nix b/pkgs/by-name/ur/urserver/package.nix
> @@ -48,7 +59,10 @@ stdenv.mkDerivation (finalAttrs: {
>      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
>      license = lib.licenses.unfree;
>      maintainers = with lib.maintainers; [ sfrijters ];
> -    platforms = [ "x86_64-linux" ];
> +    platforms = [

Done?
