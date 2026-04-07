From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-plots: init at 0.8.5
Date: Tue, 07 Apr 2026 17:31:36 +0000
Message-ID: <504949.rc3046791701@nixpkgs.nixlore.dev>
In-Reply-To: <504949.patch.7d512ae03956@nixpkgs.nixlore.dev>
References: <504949@nixpkgs.nixlore.dev> <504949.patch.7d512ae03956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504949#discussion_r3046791701
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-plots/package.nix b/pkgs/by-name/gn/gnome-plots/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +      products. It can display polar equations, and both implicit and explicit
> +      Cartesian equations. Uses OpenGL 3.3+.
> +    '';
> +    homepage = "https://github.com/alexhuntley/Plots";
> +    license = licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ rpmcruz ];
> +    mainProgram = "plots";
> +    platforms = platforms.linux;

```suggestion
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ rpmcruz ];
    mainProgram = "plots";
    platforms = lib.platforms.linux;
```
