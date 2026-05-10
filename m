From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] minizip-ng{-compat}: split compat, fixup cmake options, 4.1.0 -> 4.2.1, strictDeps, add kuflierl as maintainer
Date: Sun, 10 May 2026 12:09:34 +0000
Message-ID: <506086.rc3214820517@nixpkgs.nixlore.dev>
In-Reply-To: <506086.rc3214707851@nixpkgs.nixlore.dev>
References: <506086@nixpkgs.nixlore.dev> <506086.rc3214707851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506086#discussion_r3214820517
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minizip-ng/package.nix b/pkgs/by-name/mi/minizip-ng/package.nix
> @@ -10,71 +10,64 @@
> [...]
> +  version = "4.1.2";
>  
>    src = fetchFromGitHub {
>      owner = "zlib-ng";
>      repo = "minizip-ng";
>      rev = finalAttrs.version;
> -    hash = "sha256-H6ttsVBs437lWMBsq5baVDb9e5I6Fh+xggFre/hxGKU=";
> +    hash = "sha256-gpjM8Cqoe4kafXgl2wXhhCRx39WC94qJ1DIDyd2n0G8=";

Oh my, it seems that after experimenting with different versions and rewriting git history i accidentally rewrote the version tag to 4.1.2 instead of 4.2.1. Good catch, though sadly it doesn't fix the eval issue
