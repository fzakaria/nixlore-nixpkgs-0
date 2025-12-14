From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubioath-flutter: 7.3.0 -> 7.3.1
Date: Sun, 14 Dec 2025 17:53:41 +0000
Message-ID: <458708.rc2617363686@nixpkgs.nixlore.dev>
In-Reply-To: <458708.patch.24dd94fb62c0@nixpkgs.nixlore.dev>
References: <458708@nixpkgs.nixlore.dev> <458708.patch.24dd94fb62c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458708#discussion_r2617363686
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yubioath-flutter/package.nix b/pkgs/by-name/yu/yubioath-flutter/package.nix
> @@ -39,11 +36,7 @@ flutter335.buildFlutterApplication rec {
>        --replace-fail "../build/linux/helper" "${passthru.helper}/libexec/helper"
>    '';
>  
> -  nativeBuildInputs = [
> -    makeWrapper
> -    removeReferencesTo
> -    pkg-config

I am a bit worried if anything uses pkg-config for this package.
