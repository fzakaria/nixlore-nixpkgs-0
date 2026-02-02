From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages: iserv-proxy fixes for pkgsCross.ucrt64
Date: Mon, 02 Feb 2026 13:10:58 +0000
Message-ID: <479902.rc2754264480@nixpkgs.nixlore.dev>
In-Reply-To: <479902.rc2702701778@nixpkgs.nixlore.dev>
References: <479902@nixpkgs.nixlore.dev> <479902.rc2702701778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479902#discussion_r2754264480
X-GitHub-Login: wolfgangwalther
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

I think we can keep the commit in here and just request review from `wine` maintainers. Did so.
