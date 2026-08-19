From: "idkdontaskm3" <idkdontaskm3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pomotroid: init at 1.7.1
Date: Wed, 19 Aug 2026 19:20:19 +0000
Message-ID: <554376.rc3816036991@nixpkgs.nixlore.dev>
In-Reply-To: <554376.patch.c129d7b92c92@nixpkgs.nixlore.dev>
References: <554376@nixpkgs.nixlore.dev> <554376.patch.c129d7b92c92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554376#discussion_r3816036991
X-GitHub-Login: idkdontaskm3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pomotroid/package.nix b/pkgs/by-name/po/pomotroid/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +  pkg-config,
> +  wrapGAppsHook4,
> +  glib-networking,
> +  alsa-lib,
> +  webkitgtk_4_1,
> +  libayatana-appindicator,
> +  nix-update-script,
> +  ...

This isn't needed, you can remove this line
