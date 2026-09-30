From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber-theme: reinit at 3.38-1-unstable-2026-10-01
Date: Wed, 30 Sep 2026 12:03:31 +0000
Message-ID: <568464.rc4144352940@nixpkgs.nixlore.dev>
In-Reply-To: <568464.patch.de2ff72da0a7@nixpkgs.nixlore.dev>
References: <568464@nixpkgs.nixlore.dev> <568464.patch.de2ff72da0a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568464#discussion_r4144352940
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amber-theme/package.nix b/pkgs/by-name/am/amber-theme/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "GTK, gnome-shell and Xfce theme based on Ubuntu Ambiance";
> +    homepage = "https://github.com/lassekongo83/amber-theme";
> +    license = lib.licenses.gpl3Only;
> +    platforms = lib.platforms.linux;
> +    maintainers = [ lib.maintainers.romildo ];

Since none of the maintainers had responded to https://github.com/NixOS/nixpkgs/pull/544598 or sent a re-init PR on their own, I think it's probably not safe to say they are actively maintaining this package. Please put yourself down as the package maintainer.
