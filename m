From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Tue, 16 Sep 2025 15:23:50 +0000
Message-ID: <442904.rc2352874675@nixpkgs.nixlore.dev>
In-Reply-To: <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r2352874675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portmaster/package.nix b/pkgs/by-name/po/portmaster/package.nix
> @@ -0,0 +1,402 @@
> [...]
> +              iproute2
> +              coreutils
> +            ]
> +          } \
> +          --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath buildInputs} \
> +          --set-default GDK_BACKEND "wayland,x11" \
> +          --set QT_QPA_PLATFORM "xcb" \
> +          --unset WAYLAND_DISPLAY \

Is wayland working if we unset WAYLAND_DISPLAY?
