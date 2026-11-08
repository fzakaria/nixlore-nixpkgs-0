From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Sun, 08 Nov 2026 14:57:39 +0000
Message-ID: <583190.rc4506641545@nixpkgs.nixlore.dev>
In-Reply-To: <583190.rc4502444360@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.rc4502444360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4506641545
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum-plugins/package.nix b/pkgs/by-name/ma/magnum-plugins/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +    (lib.cmakeBool "MAGNUM_WITH_FREETYPEFONT" withFreetypeFont)
> +    (lib.cmakeBool "MAGNUM_WITH_HARFBUZZFONT" withHarfBuzzFont)
> +    (lib.cmakeBool "MAGNUM_WITH_ICOIMPORTER" withIcoImporter)
> +    (lib.cmakeBool "MAGNUM_WITH_JPEGIMAGECONVERTER" withJpegImageConverter)
> +    (lib.cmakeBool "MAGNUM_WITH_JPEGIMPORTER" withJpegImporter)
> +    (lib.cmakeBool "MAGNUM_WITH_KTXIMAGECONVERTER" withKtxImageConverter)
> +    (lib.cmakeBool "MAGNUM_WITH_KTXIMPORTER" withKtxImporter)
> +    (lib.cmakeBool "MAGNUM_WITH_MESHOPTIMIZER" withMeshOptimizer)

Done in [b9bcc92](https://github.com/NixOS/nixpkgs/pull/583190/commits/b9bcc9266e0ee3abaaeba33bcbc946267c85ed2f)
