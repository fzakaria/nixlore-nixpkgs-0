From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gruvbox-material-gtk-theme: reinit at 0-unstable-2024-08-09
Date: Wed, 30 Sep 2026 12:26:03 +0000
Message-ID: <568425.rc4144529450@nixpkgs.nixlore.dev>
In-Reply-To: <568425.patch.502f736e8ab4@nixpkgs.nixlore.dev>
References: <568425@nixpkgs.nixlore.dev> <568425.patch.502f736e8ab4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568425#discussion_r4144529450
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gruvbox-material-gtk-theme/package.nix b/pkgs/by-name/gr/gruvbox-material-gtk-theme/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "GTK Theme based off of the Gruvbox Material colour palette";
> +    homepage = "https://github.com/TheGreatMcPain/gruvbox-material-gtk";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ amadaluzia ];

Since none of the maintainers had responded to https://github.com/NixOS/nixpkgs/pull/544598 or sent a re-init PR on their own, I think it's probably not safe to say they are actively maintaining this package. Please put yourself down as the package maintainer.
