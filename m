From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cppcheck: 2.18.3 -> 2.21.0
Date: Tue, 09 Jun 2026 14:16:44 +0000
Message-ID: <529946.rc3381342934@nixpkgs.nixlore.dev>
In-Reply-To: <529946.rc3381175384@nixpkgs.nixlore.dev>
References: <529946@nixpkgs.nixlore.dev> <529946.rc3381175384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529946#discussion_r3381342934
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ay/ayatana-indicator-display/package.nix b/pkgs/by-name/ay/ayatana-indicator-display/package.nix
> @@ -39,6 +40,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    };
>  
> +  patches = [
> +    # This should be dropped once the issue is fixed upstream.
> +    (fetchpatch {
> +      url = "https://github.com/AyatanaIndicators/ayatana-indicator-display/pull/108.patch";
> +      sha256 = "sha256-OnfZCsAdpZFMTHlHRRLawWrmxiFdpkVqWkXZ6id+HYs=";
> +    })

done :+1: thanks for the quick review
