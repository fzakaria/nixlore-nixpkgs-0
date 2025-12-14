From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubioath-flutter: 7.3.0 -> 7.3.1
Date: Sun, 14 Dec 2025 18:03:02 +0000
Message-ID: <458708.rc2617369844@nixpkgs.nixlore.dev>
In-Reply-To: <458708.rc2617363686@nixpkgs.nixlore.dev>
References: <458708@nixpkgs.nixlore.dev> <458708.rc2617363686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458708#discussion_r2617369844
X-GitHub-Login: kyehn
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

pkg-config has been added to buildFlutterApplication.
