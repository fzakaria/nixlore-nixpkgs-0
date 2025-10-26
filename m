From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stellarium, kdePackages.qxlsx: fix build with QT 6.10
Date: Sun, 26 Oct 2025 23:28:49 +0000
Message-ID: <455785.rc2464164931@nixpkgs.nixlore.dev>
In-Reply-To: <455785.rc2463924991@nixpkgs.nixlore.dev>
References: <455785@nixpkgs.nixlore.dev> <455785.rc2463924991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455785#discussion_r2464164931
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/stellarium/default.nix b/pkgs/applications/science/astronomy/stellarium/default.nix
> @@ -37,6 +38,14 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-9uQ6u1+dSszmKG8eY6kSXhqsCPRGw6tulCTCrLByIxc=";
>    };
>  
> +  # patch from fedora to allow building with Qt 6.10
> +  patches = [
> +    (fetchpatch2 {

It is referencing an actual file and not a dynamically generated diff so it would be fine.
