From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] music-assistant-desktop: init at 0.3.6
Date: Fri, 15 May 2026 22:04:35 +0000
Message-ID: <514870.rc3251239166@nixpkgs.nixlore.dev>
In-Reply-To: <514870.rc3251057069@nixpkgs.nixlore.dev>
References: <514870@nixpkgs.nixlore.dev> <514870.rc3251057069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514870#discussion_r3251239166
X-GitHub-Login: SuperSandro2000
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

```suggestion
    gtk3
```
it is probably propagated by something else already but probably not wrong to add it explicitly.
