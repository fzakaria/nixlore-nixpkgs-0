From: "Redlonghead" <Redlonghead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urdf-viz: init at 0.46.1
Date: Sat, 13 Dec 2025 06:40:30 +0000
Message-ID: <470290.rc2616131282@nixpkgs.nixlore.dev>
In-Reply-To: <470290.patch.661472f81c45@nixpkgs.nixlore.dev>
References: <470290@nixpkgs.nixlore.dev> <470290.patch.661472f81c45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470290#discussion_r2616131282
X-GitHub-Login: Redlonghead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ur/urdf-viz/package.nix b/pkgs/by-name/ur/urdf-viz/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  # Tell autopatchelf about the dependency that is linked through dlopen
> +  runtimeDependencies = [
> +    pkgs.libGL
> +    pkgs.xorg.libX11
> +    pkgs.xorg.libXcursor
> +    pkgs.xorg.libXrandr
> +    pkgs.xorg.libXinerama
> +    pkgs.xorg.libXi

```suggestion
    libGL
    xorg.libX11
    xorg.libXcursor
    xorg.libXrandr
    xorg.libXinerama
    xorg.libXi
```
