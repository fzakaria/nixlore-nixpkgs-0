From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdl3-image: 3.2.4 -> 3.2.6
Date: Thu, 01 Jan 2026 13:53:15 +0000
Message-ID: <475844.rc2656373497@nixpkgs.nixlore.dev>
In-Reply-To: <475844.patch.74cb5fc92e99@nixpkgs.nixlore.dev>
References: <475844@nixpkgs.nixlore.dev> <475844.patch.74cb5fc92e99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475844#discussion_r2656373497
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-image/package.nix b/pkgs/by-name/sd/sdl3-image/package.nix
> @@ -64,6 +66,10 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "SDLIMAGE_BACKEND_IMAGEIO" enableImageIO)
>      # enable tests
>      (lib.cmakeBool "SDLIMAGE_TESTS" enableTests)
> +    # enable jxl
> +    (lib.cmakeBool "SDLIMAGE_JXL" true)
> +    # disable avif on darwin (see #400910)

```suggestion
    # disable avif on darwin (see https://github.com/NixOS/nixpkgs/issues/400910)
```
