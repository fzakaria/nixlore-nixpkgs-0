From: "ElSebas41" <ElSebas41@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-hyprland: init at 1.3
Date: Fri, 01 May 2026 21:51:18 +0000
Message-ID: <515253.rc3175354788@nixpkgs.nixlore.dev>
In-Reply-To: <515253.rc3174975883@nixpkgs.nixlore.dev>
References: <515253@nixpkgs.nixlore.dev> <515253.rc3174975883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515253#discussion_r3175354788
X-GitHub-Login: ElSebas41
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-hyprland/package.nix b/pkgs/by-name/ca/catppuccin-hyprland/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +    meta = {
> +      description = "Soothing pastel theme for Hyprland";
> +      homepage = "https://github.com/catppuccin/hyprland";
> +      changelog = "https://github.com/catppuccin/hyprland/releases/tag/v${finalAttrs.version}";
> +      license = lib.licenses.mit;
> +      maintainers = with lib.maintainers; [ ElSebas41 ];
> +      platforms = lib.platforms.linux;

Yes, but hyprland is only for Linux. Does that matter?
