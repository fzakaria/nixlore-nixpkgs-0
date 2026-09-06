From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokyonight-gtk-theme: init at 2025.10.23
Date: Sun, 06 Sep 2026 23:02:29 +0000
Message-ID: <549881.rc3945537368@nixpkgs.nixlore.dev>
In-Reply-To: <549881.rc3729339407@nixpkgs.nixlore.dev>
References: <549881@nixpkgs.nixlore.dev> <549881.rc3729339407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549881#discussion_r3945537368
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tokyonight-gtk-theme/package.nix b/pkgs/by-name/to/tokyonight-gtk-theme/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +      description = "GTK theme based on the Tokyo Night colour palette";
> +      homepage = "https://github.com/Fausto-Korpsvart/Tokyonight-GTK-Theme";
> +      license = lib.licenses.gpl3Plus;
> +      maintainers = with lib.maintainers; [
> +        garaiza-93
> +        d3vil0p3r
> +      ];
> +      platforms = lib.platforms.unix;

Fixed
