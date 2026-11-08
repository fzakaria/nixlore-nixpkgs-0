From: "mosra" <mosra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Sun, 08 Nov 2026 12:47:41 +0000
Message-ID: <583190.rc4506265629@nixpkgs.nixlore.dev>
In-Reply-To: <583190.rc4486270390@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.rc4486270390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4506265629
X-GitHub-Login: mosra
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

The Assimp tests are no longer failing with 6.0.5 as of mosra/magnum-plugins@8854e0fe33c02cb93d9e32ecada1d6d31fb5a509 and mosra/magnum-plugins@b99e314c51ed2e47eb408d6b921f802d90102ecb.
