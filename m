From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flent: 2.2.0 -> 2.3.0, qt5 -> qt6, add binaries
Date: Mon, 22 Jun 2026 16:24:23 +0000
Message-ID: <532505.rc3453843545@nixpkgs.nixlore.dev>
In-Reply-To: <532505.patch.5c60e5cf4b55@nixpkgs.nixlore.dev>
References: <532505@nixpkgs.nixlore.dev> <532505.patch.5c60e5cf4b55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532505#discussion_r3453843545
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flent/package.nix b/pkgs/by-name/fl/flent/package.nix
> @@ -2,30 +2,45 @@
> [...]
>      setuptools
>      sphinx
>    ];
>  
> -  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
> +  nativeBuildInputs = [ qt6.wrapQtAppsHook ];
> +  buildInputs = [ qt6.qtbase ];
> +  makeWrapperArgs = [

```suggestion
  nativeBuildInputs = [ qt6.wrapQtAppsHook ];

  buildInputs = [ qt6.qtbase ];

  makeWrapperArgs = [
```
nit
