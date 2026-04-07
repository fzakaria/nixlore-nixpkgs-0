From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-plots: init at 0.8.5
Date: Tue, 07 Apr 2026 17:31:14 +0000
Message-ID: <504949.rc3046789939@nixpkgs.nixlore.dev>
In-Reply-To: <504949.patch.7d512ae03956@nixpkgs.nixlore.dev>
References: <504949@nixpkgs.nixlore.dev> <504949.patch.7d512ae03956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504949#discussion_r3046789939
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-plots/package.nix b/pkgs/by-name/gn/gnome-plots/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    # Install desktop entry and icons
> +    install -Dm644 res/com.github.alexhuntley.Plots.desktop \
> +      $out/share/applications/com.github.alexhuntley.Plots.desktop
> +    install -Dm644 res/com.github.alexhuntley.Plots.svg \
> +      $out/share/icons/hicolor/scalable/apps/com.github.alexhuntley.Plots.svg
> +    install -Dm644 res/com.github.alexhuntley.Plots-symbolic.svg \
> +      $out/share/icons/hicolor/symbolic/apps/com.github.alexhuntley.Plots-symbolic.svg
> +    install -Dm644 res/com.github.alexhuntley.Plots.metainfo.xml \

```suggestion
    install -Dm444 res/com.github.alexhuntley.Plots.desktop \
      $out/share/applications/com.github.alexhuntley.Plots.desktop
    install -Dm444 res/com.github.alexhuntley.Plots.svg \
      $out/share/icons/hicolor/scalable/apps/com.github.alexhuntley.Plots.svg
    install -Dm444 res/com.github.alexhuntley.Plots-symbolic.svg \
      $out/share/icons/hicolor/symbolic/apps/com.github.alexhuntley.Plots-symbolic.svg
    install -Dm444 res/com.github.alexhuntley.Plots.metainfo.xml \
```
