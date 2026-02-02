From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages: iserv-proxy fixes for pkgsCross.ucrt64
Date: Mon, 02 Feb 2026 18:41:06 +0000
Message-ID: <479902.rc2755740972@nixpkgs.nixlore.dev>
In-Reply-To: <479902.rc2702701778@nixpkgs.nixlore.dev>
References: <479902@nixpkgs.nixlore.dev> <479902.rc2702701778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479902#discussion_r2755740972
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

And does 11.0 need a different version (less backported, closer to the patch as landed)?
