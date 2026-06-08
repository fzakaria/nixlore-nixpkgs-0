From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yacreader: 9.16.3 -> 10.0.0
Date: Mon, 08 Jun 2026 14:58:34 +0000
Message-ID: <527314.rc3374218761@nixpkgs.nixlore.dev>
In-Reply-To: <527314.rc3369865332@nixpkgs.nixlore.dev>
References: <527314@nixpkgs.nixlore.dev> <527314.rc3369865332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527314#discussion_r3374218761
X-GitHub-Login: RossSmyth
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

oops, good catch
