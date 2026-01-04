From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] waifu2x-ncnn-vulkan: init at 20250915
Date: Sun, 04 Jan 2026 17:30:53 +0000
Message-ID: <464214.rc2659814378@nixpkgs.nixlore.dev>
In-Reply-To: <464214.r3625102554@nixpkgs.nixlore.dev>
References: <464214@nixpkgs.nixlore.dev> <464214.r3625102554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464214#discussion_r2659814378
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waifu2x-ncnn-vulkan/package.nix b/pkgs/by-name/wa/waifu2x-ncnn-vulkan/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  '';
> +
> +  cmakeFlags = [
> +    "-DUSE_SYSTEM_NCNN=ON"
> +    "-DUSE_SYSTEM_WEBP=ON"
> +    "-DUSE_SYSTEM_JPEG=ON"
> +    "-DUSE_SYSTEM_ZLIB=ON"
> +    "-DUSE_SYSTEM_PNG=ON"

```suggestion
    (lib.cmakebool "USE_SYSTEM_NCNN" true)
    (lib.cmakebool "USE_SYSTEM_WEBP" true)
    (lib.cmakebool "USE_SYSTEM_JPEG" true)
    (lib.cmakebool "USE_SYSTEM_ZLIB" true)
    (lib.cmakebool "USE_SYSTEM_PNG" true)
```
