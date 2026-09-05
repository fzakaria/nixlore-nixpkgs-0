From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dora-ssr: init at 1.9.2
Date: Sat, 05 Sep 2026 16:28:44 +0000
Message-ID: <559941.rc3941254389@nixpkgs.nixlore.dev>
In-Reply-To: <559941.patch.4c3f836e1cdd@nixpkgs.nixlore.dev>
References: <559941@nixpkgs.nixlore.dev> <559941.patch.4c3f836e1cdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559941#discussion_r3941254389
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dora-ssr/package.nix b/pkgs/by-name/do/dora-ssr/package.nix
> @@ -0,0 +1,203 @@
> [...]
> +    HOST_ARCH="${hostArch}"
> +    BGFX_ARCH="${bgfxArch}"
> +    WA_GO_ARCH="${waGoArch}"
> +    WA_LIB_ARCH="${waLibArch}"
> +    RUST_TARGET="${rustTarget}"
> +
> +    echo "=== [1/6] SDL2 ==="
> +    cd Source/3rdParty/SDL2

can't you use nixpkgs packaged libs for this? start trying to add them in nativeBuildInputs
