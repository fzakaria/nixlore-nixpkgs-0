From: "idkdontaskm3" <idkdontaskm3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mediaharbor: init at 2.1.0
Date: Fri, 07 Aug 2026 04:29:13 +0000
Message-ID: <550041.rc3733432453@nixpkgs.nixlore.dev>
In-Reply-To: <550041.rc3733365417@nixpkgs.nixlore.dev>
References: <550041@nixpkgs.nixlore.dev> <550041.rc3733365417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550041#discussion_r3733432453
X-GitHub-Login: idkdontaskm3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mediaharbor/package.nix b/pkgs/by-name/me/mediaharbor/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +    glib.dev
> +    gtk3.dev
> +    harfbuzz.dev
> +    libsoup_3.dev
> +    pango.dev
> +    webkitgtk_4_1.dev
> +    zlib.dev
> +  ];

For some reason it would not build without manually adding them to the path, I wasted like 2 hours just adding them to buildinputs and removing them, package config just could not find them unless manually adding them with the .dev as well, ill try building without again, but this may need to stay.
