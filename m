From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _90secondportraits: inline let bindings to reflect new finalAttrs pattern, hardcode finalAttrs.pname
Date: Tue, 17 Nov 2026 05:43:57 +0000
Message-ID: <589215.rc4595814738@nixpkgs.nixlore.dev>
In-Reply-To: <589215.patch.e23e38694267@nixpkgs.nixlore.dev>
References: <589215@nixpkgs.nixlore.dev> <589215.patch.e23e38694267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589215#discussion_r4595814738
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_9/_90secondportraits/package.nix b/pkgs/by-name/_9/_90secondportraits/package.nix
> @@ -75,6 +60,18 @@ stdenv.mkDerivation rec {
>      runHook postInstall
>    '';
>  
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "90secondportraits";
> +      exec = "90secondportraits";
> +      icon = icon;

seems like the icon can be inlined too?
