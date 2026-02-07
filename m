From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: 0.14.0 -> 0.15.0
Date: Sat, 07 Feb 2026 02:45:20 +0000
Message-ID: <487740.rc2776798527@nixpkgs.nixlore.dev>
In-Reply-To: <487740.patch.78bee42eee2c@nixpkgs.nixlore.dev>
References: <487740@nixpkgs.nixlore.dev> <487740.patch.78bee42eee2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487740#discussion_r2776798527
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waybar/package.nix b/pkgs/by-name/wa/waybar/package.nix
> @@ -71,25 +71,25 @@
> [...]
> +    tag = "v0.10.7-beta";
> +    hash = "sha256-IX1B375gTwVDRjpRfwKGuzTAZOV2pgDWzUd4bW2cTDU=";
>    };
>  
>    postUnpack = lib.optional cavaSupport ''
>      pushd "$sourceRoot"
> -    cp -R --no-preserve=mode,ownership ${finalAttrs.libcavaSrc} subprojects/cava-0.10.4
> +    cp -R --no-preserve=mode,ownership ${finalAttrs.libcavaSrc} subprojects/cava-0.10.7

```suggestion
    cp -R --no-preserve=mode,ownership ${finalAttrs.libcavaSrc} subprojects/cava-0.10.7-beta
```
