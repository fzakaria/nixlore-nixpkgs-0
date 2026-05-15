From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] music-assistant-desktop: init at 0.3.6
Date: Fri, 15 May 2026 23:38:25 +0000
Message-ID: <514870.rc3251519763@nixpkgs.nixlore.dev>
In-Reply-To: <514870.rc3251057069@nixpkgs.nixlore.dev>
References: <514870@nixpkgs.nixlore.dev> <514870.rc3251057069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514870#discussion_r3251519763
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant-companion/package.nix b/pkgs/by-name/mu/music-assistant-companion/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
> +    alsa-lib
> +    atk
> +    dbus
> +    glib-networking
> +    libappindicator-gtk3
> +    pulseaudio
> +    rubyPackages.gdk3

hum, I added that because something was missing, but I can't find what.

Just played a few songs to be sure, and yes, everything seems to work without rubyPackages.gdk3.
