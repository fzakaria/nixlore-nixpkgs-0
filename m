From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lavanda-gtk-theme: reinit at 2024-04-28
Date: Wed, 30 Sep 2026 12:14:56 +0000
Message-ID: <568461.rc4144444719@nixpkgs.nixlore.dev>
In-Reply-To: <568461.patch.c0a05e44b3ad@nixpkgs.nixlore.dev>
References: <568461@nixpkgs.nixlore.dev> <568461.patch.c0a05e44b3ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568461#discussion_r4144444719
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lavanda-gtk-theme/package.nix b/pkgs/by-name/la/lavanda-gtk-theme/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Lavanda gtk theme for linux desktops";
> +    homepage = "https://github.com/vinceliuice/Lavanda-gtk-theme";
> +    license = lib.licenses.gpl3Plus;
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ dretyuiop ];

Since none of the maintainers had responded to https://github.com/NixOS/nixpkgs/pull/544598 or sent a re-init PR on their own, I think it's probably not safe to say they are actively maintaining this package. Please put yourself down as the package maintainer.
