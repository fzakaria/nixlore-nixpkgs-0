From: "joncorv" <joncorv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmrs-gui: init at 1.5.1
Date: Wed, 03 Dec 2025 05:25:51 +0000
Message-ID: <467311.rc2583664428@nixpkgs.nixlore.dev>
In-Reply-To: <467311.rc2583581507@nixpkgs.nixlore.dev>
References: <467311@nixpkgs.nixlore.dev> <467311.rc2583581507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467311#discussion_r2583664428
X-GitHub-Login: joncorv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmrs/package.nix b/pkgs/by-name/nm/nmrs/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    wayland
> +    glib
> +    gobject-introspection
> +    gtk4
> +    libadwaita
> +  ];
> +
> +  doCheck = false;

The app has a smoke test, that tries to initialize gtk4. If doCheck isn't set to false, it fails. Thoughts on how i rectify that?
