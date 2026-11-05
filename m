From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Thu, 05 Nov 2026 21:50:11 +0000
Message-ID: <583190.rc4486489556@nixpkgs.nixlore.dev>
In-Reply-To: <583190.rc4486270390@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.rc4486270390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4486489556
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum-plugins/package.nix b/pkgs/by-name/ma/magnum-plugins/package.nix
> @@ -0,0 +1,187 @@
> [...]
> +  preCheck = ''
> +    # Point Corrade to the built plugins in the build directory
> +    export CORRADE_PLUGIN_PATH="$buildDir/lib/magnum"
> +  '';
> +
> +  # FIXME:
> +  # Failing tests are :
> +  # - AssimpImporter -> probably due to ASSIMP 6 not being fully supported upstream

In my limited experience, assimp behavior frequently breaks, so not surprised there.
