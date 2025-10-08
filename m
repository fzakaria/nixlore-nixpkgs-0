From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprqt6engine: init at 0.1.0
Date: Wed, 08 Oct 2025 16:00:26 +0000
Message-ID: <437798.rc2414353268@nixpkgs.nixlore.dev>
In-Reply-To: <437798.rc2414226719@nixpkgs.nixlore.dev>
References: <437798@nixpkgs.nixlore.dev> <437798.rc2414226719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437798#discussion_r2414353268
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprqt6engine/package.nix b/pkgs/by-name/hy/hyprqt6engine/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    PLUGINDIR = "${placeholder "out"}/lib/qt-6";
> +  };
> +
> +  meta = {
> +    homepage = "https://github.com/hyprwm/hyprqt6engine";
> +    description = "Qt6 theme provider for Hyprland";
> +    license = lib.licenses.bsd3;
> +    platforms = lib.platforms.linux;

We also expect new package additions to be maintained by the person who adds it. Please add yourself to meta.maintainers.
