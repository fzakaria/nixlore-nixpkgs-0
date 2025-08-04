From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hue: init at 1.0.0
Date: Mon, 04 Aug 2025 20:02:19 +0000
Message-ID: <427730.rc2252465162@nixpkgs.nixlore.dev>
In-Reply-To: <427730.patch.6db58be14539@nixpkgs.nixlore.dev>
References: <427730@nixpkgs.nixlore.dev> <427730.patch.6db58be14539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427730#discussion_r2252465162
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hue/package.nix b/pkgs/by-name/hu/hue/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    alsa-lib
> +    libGL
> +    libjack2
> +    libxkbcommon
> +    xorg.libxcb
> +    xorg.libXcursor
> +    xorg.libX11
> +    xorg.xcbutilwm

```suggestion
    libxcb
    libXcursor
    libX11
    xcbutilwm
```
