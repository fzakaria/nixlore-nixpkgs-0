From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdash: init at 0-unstable-2023-06-24
Date: Tue, 22 Jul 2025 19:37:44 +0000
Message-ID: <427542.rc2223671047@nixpkgs.nixlore.dev>
In-Reply-To: <427542.patch.9c72a507de8e@nixpkgs.nixlore.dev>
References: <427542@nixpkgs.nixlore.dev> <427542.patch.9c72a507de8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427542#discussion_r2223671047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdash/package.nix b/pkgs/by-name/gd/gdash/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [
> +    glib.dev
> +    gtk3.dev
> +    SDL2_mixer.dev

```suggestion
    glib
    gtk3
    SDL2_mixer
```
This is done automatically
