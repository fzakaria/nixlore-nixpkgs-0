From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland-satellite: fix dropdown closing instantly
Date: Fri, 18 Sep 2026 06:48:17 +0000
Message-ID: <564273.rc4044457391@nixpkgs.nixlore.dev>
In-Reply-To: <564273.rc4043989652@nixpkgs.nixlore.dev>
References: <564273@nixpkgs.nixlore.dev> <564273.rc4043989652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564273#discussion_r4044457391
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xw/xwayland-satellite/package.nix b/pkgs/by-name/xw/xwayland-satellite/package.nix
> @@ -22,6 +23,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      hash = "sha256-Mb7jpqnrcYCfNSItIkkHpuR3YxWFxPuIBfcwNKlRBkk=";
>    };
>  
> +  patches = [
> +    # fix steam dropdowns closing instantly and unity add component not focusing
> +    (fetchpatch2 {
> +      url = "https://patch-diff.githubusercontent.com/raw/Supreeeme/xwayland-satellite/pull/494.diff";
> +      hash = "sha256-7g0eZD/XTSQjcAuGq7keAWMXj2NOKMwGFhQa3NZfnAM=";

Thank you. Didn't see, that the 6 commits in the PR got combined into a single one as they got merged. Thought the PR was pretty stable to use as the diff, since it was already merged.
