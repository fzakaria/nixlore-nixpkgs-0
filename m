From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite-gtk-theme: reinit at 2026-08-23
Date: Wed, 30 Sep 2026 12:26:00 +0000
Message-ID: <568455.rc4144528976@nixpkgs.nixlore.dev>
In-Reply-To: <568455.patch.87838abea369@nixpkgs.nixlore.dev>
References: <568455@nixpkgs.nixlore.dev> <568455.patch.87838abea369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568455#discussion_r4144528976
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphite-gtk-theme/package.nix b/pkgs/by-name/gr/graphite-gtk-theme/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +    passthru.updateScript = gitUpdater { };
> +
> +    meta = {
> +      description = "Flat Gtk+ theme based on Elegant Design";
> +      homepage = "https://github.com/vinceliuice/Graphite-gtk-theme";
> +      license = lib.licenses.gpl3Only;
> +      platforms = lib.platforms.unix;
> +      maintainers = [ lib.maintainers.romildo ];

Since none of the maintainers had responded to https://github.com/NixOS/nixpkgs/pull/544598 or sent a re-init PR on their own, I think it's probably not safe to say they are actively maintaining this package. Please put yourself down as the package maintainer.
