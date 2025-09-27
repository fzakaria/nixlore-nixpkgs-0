From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrandr-invert-colors: fix build and use current best practices.
Date: Sat, 27 Sep 2025 07:58:10 +0000
Message-ID: <442653.rc2383980254@nixpkgs.nixlore.dev>
In-Reply-To: <442653.patch.c7c97059256d@nixpkgs.nixlore.dev>
References: <442653@nixpkgs.nixlore.dev> <442653.patch.c7c97059256d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442653#discussion_r2383980254
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrandr-invert-colors/package.nix b/pkgs/by-name/xr/xrandr-invert-colors/package.nix
> @@ -3,33 +3,39 @@
>    stdenv,
>    fetchFromGitHub,
>    libXrandr,
> +  xorg,

```suggestion
  libxcb,
```

Makes for easier overriding (and we're already getting `libXrandr` from `xorg` package set anyway...)
