From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] minizip-ng{-compat}: split compat, fixup cmake options, 4.1.0 -> 4.2.1, strictDeps, add kuflierl as maintainer
Date: Sun, 10 May 2026 10:34:59 +0000
Message-ID: <506086.rc3214707851@nixpkgs.nixlore.dev>
In-Reply-To: <506086.patch.edcd4f4efbd6@nixpkgs.nixlore.dev>
References: <506086@nixpkgs.nixlore.dev> <506086.patch.edcd4f4efbd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506086#discussion_r3214707851
X-GitHub-Login: leana8959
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

I got a hash mismatch when building this package. Maybe upstream moved their tags?

```suggestion
    hash = "sha256-f5lXBiXIBa2hg04r1vwQGz6k+nflQRubB42bV8c6b9E=";
```
