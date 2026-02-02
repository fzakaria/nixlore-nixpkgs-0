From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages: iserv-proxy fixes for pkgsCross.ucrt64
Date: Mon, 02 Feb 2026 18:29:08 +0000
Message-ID: <479902.rc2755700225@nixpkgs.nixlore.dev>
In-Reply-To: <479902.rc2702701778@nixpkgs.nixlore.dev>
References: <479902@nixpkgs.nixlore.dev> <479902.rc2702701778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479902#discussion_r2755700225
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/sources.nix b/pkgs/applications/emulators/wine/sources.nix
> @@ -123,6 +123,9 @@ rec {
>      patches = [
>        # Also look for root certificates at $NIX_SSL_CERT_FILE
>        ./cert-path.patch
> +
> +      # Backported https://gitlab.winehq.org/wine/wine/-/merge_requests/9917
> +      ./accept-dlls-from-device-paths.patch

Given an open PR for Wine update, what are the applicability conditions of the patch and will it still be needed in, hopefully, a week when Wine 11 is in Nixpkgs?
