From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xvfb: convert build to meson
Date: Tue, 17 Feb 2026 18:49:07 +0000
Message-ID: <491422.rc2818553367@nixpkgs.nixlore.dev>
In-Reply-To: <491422.patch.61e2b545a069@nixpkgs.nixlore.dev>
References: <491422@nixpkgs.nixlore.dev> <491422.patch.61e2b545a069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491422#discussion_r2818553367
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xv/xvfb/package.nix b/pkgs/by-name/xv/xvfb/package.nix
> @@ -37,12 +42,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    meson
> +    ninja
> +    pkg-config
> +  ];
>  
>    buildInputs = [
>      dri-pkgconfig-stub
> +    fontutil

```suggestion
    font-util
```
