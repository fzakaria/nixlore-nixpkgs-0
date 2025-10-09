From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprqt6engine: init at 0.1.0
Date: Thu, 09 Oct 2025 03:07:40 +0000
Message-ID: <437798.rc2415455126@nixpkgs.nixlore.dev>
In-Reply-To: <437798.patch.d704fc68be07@nixpkgs.nixlore.dev>
References: <437798@nixpkgs.nixlore.dev> <437798.patch.d704fc68be07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437798#discussion_r2415455126
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprqt6engine/package.nix b/pkgs/by-name/hy/hyprqt6engine/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/hyprwm/hyprqt6engine";
> +    description = "Qt6 theme provider for Hyprland";
> +    license = lib.licenses.bsd3;
> +    platforms = lib.platforms.linux;
> +    maintainers = [
> +      lib.teams.hyprland

There is a team attribute for this. meta.teams.
