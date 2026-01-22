From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] various: move qt6 applications to by-name (easy cases)
Date: Thu, 22 Jan 2026 23:02:39 +0000
Message-ID: <476463.rc2718949965@nixpkgs.nixlore.dev>
In-Reply-To: <476463.patch.2dc0ec1cd338@nixpkgs.nixlore.dev>
References: <476463@nixpkgs.nixlore.dev> <476463.patch.2dc0ec1cd338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476463#discussion_r2718949965
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qt/qtcreator/package.nix b/pkgs/by-name/qt/qtcreator/package.nix
> @@ -1,37 +1,25 @@
> [...]
> -  wrapQtAppsHook,
> +  qt6,
>    yaml-cpp,
>    litehtml,
>    libsecret,
>    gumbo,
> -  llvmPackages,
> +  llvmPackages_21,

Same as above
```suggestion
  llvmPackages_21,
  stdenv' ? llvmPackages_21.stdenv,
```
