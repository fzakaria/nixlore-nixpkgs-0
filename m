From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rvgl-launcher: init at 0.1.23.1030a4-rev1
Date: Tue, 30 Jun 2026 06:17:28 +0000
Message-ID: <501666.rc3496565496@nixpkgs.nixlore.dev>
In-Reply-To: <501666.patch.bfb0a06f75ea@nixpkgs.nixlore.dev>
References: <501666@nixpkgs.nixlore.dev> <501666.patch.bfb0a06f75ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501666#discussion_r3496565496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rv/rvgl-launcher/package.nix b/pkgs/by-name/rv/rvgl-launcher/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +
> +      p7zip # Only needed by the actual game when launched, to manage the RVGL packages the game itself uses.
> +
> +      SDL2
> +      SDL2_image
> +      libvorbis
> +      fluidsynth
> +      gtk3 # This gtk3 package is not strictly needed but it will write constant errors to the log without it.

```suggestion
      gtk3
```
so it is needed after all
