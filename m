From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yacreader: 9.16.3 -> 10.0.0
Date: Sun, 07 Jun 2026 18:23:17 +0000
Message-ID: <527314.rc3369865332@nixpkgs.nixlore.dev>
In-Reply-To: <527314.patch.5b52806222e1@nixpkgs.nixlore.dev>
References: <527314@nixpkgs.nixlore.dev> <527314.patch.5b52806222e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527314#discussion_r3369865332
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yacreader/package.nix b/pkgs/by-name/ya/yacreader/package.nix
> @@ -2,50 +2,88 @@
> [...]
>    nativeBuildInputs = [
> -    libsForQt5.qmake
> -    libsForQt5.qttools # for translations
> -    libsForQt5.wrapQtAppsHook
> +    cmake
>      pkg-config
> +    qtPackages.wrapQtAppsHook
> +    breakpointHook

```suggestion
```
