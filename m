From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mojave-gtk-theme: reinit at 2024-11-15
Date: Wed, 30 Sep 2026 12:27:13 +0000
Message-ID: <568456.rc4144539723@nixpkgs.nixlore.dev>
In-Reply-To: <568456.patch.3729990b4b3b@nixpkgs.nixlore.dev>
References: <568456@nixpkgs.nixlore.dev> <568456.patch.3729990b4b3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568456#discussion_r4144539723
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mojave-gtk-theme/package.nix b/pkgs/by-name/mo/mojave-gtk-theme/package.nix
> @@ -0,0 +1,168 @@
> [...]
> +        --icon nixos \
> +        --dest $out/share/themes
> +
> +      rm $out/share/themes/*/COPYING
> +
> +      # The GTK2 themes need gtk-engine-murrine and gtk_engines, which are no
> +      # longer packaged.
> +      rm -r $out/share/themes/*/gtk-2.0

It'd be great if you could have it such that the gtk 2 stuff that needs gtk-engine-murrine was never built in the first place. Consider sending a patch upstream?
