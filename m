From: "ElSebas41" <ElSebas41@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-hyprland: init at 1.3
Date: Fri, 01 May 2026 15:39:57 +0000
Message-ID: <515253.rc3173847211@nixpkgs.nixlore.dev>
In-Reply-To: <515253.rc3172688917@nixpkgs.nixlore.dev>
References: <515253@nixpkgs.nixlore.dev> <515253.rc3172688917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515253#discussion_r3173847211
X-GitHub-Login: ElSebas41
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-hyprland/package.nix b/pkgs/by-name/ca/catppuccin-hyprland/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +      for FLAVOUR in ${toString catppuccinFlavours}; do
> +        cp -va $src/themes/"$FLAVOUR".conf $out/share/themes/catppuccin-hyprland-themes
> +      done;
> +
> +      runHook postInstall
> +    '';
> +

Thanks
