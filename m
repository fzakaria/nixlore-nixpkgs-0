From: "luytan" <luytan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cardwire: init and nixos/cardwired: init
Date: Wed, 12 Aug 2026 10:05:10 +0000
Message-ID: <520557.rc3765435683@nixpkgs.nixlore.dev>
In-Reply-To: <520557.rc3762477361@nixpkgs.nixlore.dev>
References: <520557@nixpkgs.nixlore.dev> <520557.rc3762477361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520557#discussion_r3765435683
X-GitHub-Login: luytan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cardwire/package.nix b/pkgs/by-name/ca/cardwire/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +      --prefix LD_LIBRARY_PATH : ${
> +        lib.makeLibraryPath [
> +          wayland
> +          libxkbcommon
> +          vulkan-loader
> +          libGL
> +        ]
> +      }

i tried, the libs are opened at runtime, udev can be removed from the wrap tho
