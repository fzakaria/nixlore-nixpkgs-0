From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] materia-theme: reinit without gtk-engine-murrine
Date: Fri, 28 Aug 2026 14:58:08 +0000
Message-ID: <556957.rc3881612278@nixpkgs.nixlore.dev>
In-Reply-To: <556957.patch.b9f2f1ad9f48@nixpkgs.nixlore.dev>
References: <556957@nixpkgs.nixlore.dev> <556957.patch.b9f2f1ad9f48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556957#discussion_r3881612278
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/materia-theme/package.nix b/pkgs/by-name/ma/materia-theme/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Material Design theme for GNOME/GTK based desktop environments";
> +    homepage = "https://github.com/nana-4/materia-theme";
> +    license = lib.licenses.gpl2Only;
> +    platforms = lib.platforms.all;
> +  };

Wait whoops sorry I just noticed this needs someone added as a maintainer
