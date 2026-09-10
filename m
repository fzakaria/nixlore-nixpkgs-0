From: "BohdanTkachenko" <BohdanTkachenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity-hub: init at 2.12.2
Date: Thu, 10 Sep 2026 02:08:15 +0000
Message-ID: <524225.rc3974828981@nixpkgs.nixlore.dev>
In-Reply-To: <524225.rc3786539390@nixpkgs.nixlore.dev>
References: <524225@nixpkgs.nixlore.dev> <524225.rc3786539390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524225#discussion_r3974828981
X-GitHub-Login: BohdanTkachenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-hub/package.nix b/pkgs/by-name/an/antigravity-hub/package.nix
> @@ -0,0 +1,183 @@
> [...]
> +    cups
> +    dbus
> +    expat
> +    fontconfig
> +    freetype
> +    gdk-pixbuf
> +    glib
> +    gsettings-desktop-schemas

Right. It is only in buildInputs now so glib's setup hook picks the schemas up for wrapGAppsHook3; there is no makeLibraryPath anymore.
