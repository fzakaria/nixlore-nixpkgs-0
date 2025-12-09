From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distroshelf: 1.0.15 -> 1.3.0
Date: Tue, 09 Dec 2025 15:22:22 +0000
Message-ID: <468565.rc2603125007@nixpkgs.nixlore.dev>
In-Reply-To: <468565.patch.b8bc6eed2bf8@nixpkgs.nixlore.dev>
References: <468565@nixpkgs.nixlore.dev> <468565.patch.b8bc6eed2bf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468565#discussion_r2603125007
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/distroshelf/package.nix b/pkgs/by-name/di/distroshelf/package.nix
> @@ -1,52 +1,83 @@
> [...]
> +    glib
> +    gsettings-desktop-schemas
> +    gtk4
> +    pango
> +    vte-gtk4
>    ];
>  
> +  preFixup = ''

use gappsWrapperArgs
