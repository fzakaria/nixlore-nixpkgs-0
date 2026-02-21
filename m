From: "Mr-Banana-Egg" <Mr-Banana-Egg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-nocsd: create package and add mrbananaegg as maintainer
Date: Sat, 21 Feb 2026 03:46:40 +0000
Message-ID: <492094.rc2835782851@nixpkgs.nixlore.dev>
In-Reply-To: <492094.rc2828536804@nixpkgs.nixlore.dev>
References: <492094@nixpkgs.nixlore.dev> <492094.rc2828536804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492094#discussion_r2835782851
X-GitHub-Login: Mr-Banana-Egg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtk-nocsd/package.nix b/pkgs/by-name/gt/gtk-nocsd/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    gtk3
> +    libadwaita
> +    glib
> +    gobject-introspection
> +  ];
> +  buildPhase = ''
> +    runHook preBuild
> +    gcc -fPIC -shared ./Source/GTK-NoCSD.c -o libgtk-nocsd.so.0 \

I see, I have rebased my code base to make only two commits with the names you suggested and removed the `buildPhase`.
