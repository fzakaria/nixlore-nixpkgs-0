From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidiaPackages.new_feature: 590.48.01 -> 610.43.02
Date: Tue, 26 May 2026 17:05:01 +0000
Message-ID: <524509.rc3305517822@nixpkgs.nixlore.dev>
In-Reply-To: <524509.patch.89aa2092d424@nixpkgs.nixlore.dev>
References: <524509@nixpkgs.nixlore.dev> <524509.patch.89aa2092d424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524509#discussion_r3305517822
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -90,12 +90,12 @@ rec {
> [...]
> -    sha256_aarch64 = "sha256-jl6lQWsgF6ya22sAhYPpERJ9r+wjnWzbGnINDpUMzsk=";
> -    openSha256 = "sha256-uqNfImwTKhK8gncUdP1TPp0D6Gog4MSeIJMZQiJWDoE=";
> -    settingsSha256 = "sha256-Y45pryyM+6ZTJyRaRF3LMKaiIWxB5gF5gGEEcQVr9nA=";
> -    persistencedSha256 = "sha256-5FoeUaRRMBIPEWGy4Uo0Aho39KXmjzQsuAD9m/XkNpA=";
> +    version = "610.43.02";
> +    sha256_64bit = "sha256-MDSgVLtM33dS/43CclZMsQVROAS/9TU4lFkBsWyndGM=";
> +    sha256_aarch64 = "sha256-isWTnokUA/dzWocFBLalnk4+O5gSExVjs3dVpdYTU88=";
> +    openSha256 = "sha256-8EzHTg1uGt5Y9zct3kE6W7ECQaUhsS3gjJNakBPyN9Q=";

this hash won't match github, since it differs from the CDN version, so for now it should be marked a draft
