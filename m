From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 1.7.38 -> 2.0.64
Date: Thu, 06 Nov 2025 20:59:25 +0000
Message-ID: <456882.rc2500849235@nixpkgs.nixlore.dev>
In-Reply-To: <456882.patch.86c0e22c9c6d@nixpkgs.nixlore.dev>
References: <456882@nixpkgs.nixlore.dev> <456882.patch.86c0e22c9c6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456882#discussion_r2500849235
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -92,6 +92,8 @@ in
>      ]
>      ++ lib.platforms.darwin;
>      mainProgram = "cursor";
> +    # Unable to fetch the aarch64 Linux AppImage see https://github.com/NixOS/nixpkgs/pull/456882 or https://forum.cursor.com/t/broken-download-link-for-aarch64-appimage-for-version-2-0-34/140048
> +    broken = stdenv.hostPlatform.system == "aarch64-linux";

```suggestion
```
