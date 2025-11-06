From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 1.7.38 -> 2.0.64
Date: Thu, 06 Nov 2025 20:59:48 +0000
Message-ID: <456882.rc2500850266@nixpkgs.nixlore.dev>
In-Reply-To: <456882.patch.86c0e22c9c6d@nixpkgs.nixlore.dev>
References: <456882@nixpkgs.nixlore.dev> <456882.patch.86c0e22c9c6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456882#discussion_r2500850266
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -16,20 +16,20 @@ let
> [...]
> +      url = "https://downloads.cursor.com/production/8e4da76ad196925accaa169efcae28c45454cce3/linux/x64/Cursor-2.0.43-x86_64.AppImage";
> +      hash = "sha256-ok+7uBlI9d3a5R5FvMaWlbPM6tX2eCse7jZ7bmlPExY=";
>      };
>      aarch64-linux = fetchurl {
> -      url = "https://downloads.cursor.com/production/9675251a06b1314d50ff34b0cbe5109b78f848cd/linux/arm64/Cursor-1.7.52-aarch64.AppImage";
> -      hash = "sha256-96zL0pmcrEyDEy8oW2qWk6RM8XGE4Gd2Aa3Hhq0qvk0=";
> +      url = "https://downloads.cursor.com/production/8e4da76ad196925accaa169efcae28c45454cce3/linux/arm64/Cursor-2.0.43-aarch64.AppImage";
> +      hash = lib.fakeHash; # Unable to fetch, see comment below for meta.broken

```suggestion
      hash = lib.fakeHash;
```
