From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Mon, 16 Nov 2026 14:09:55 +0000
Message-ID: <583190.rc4586780920@nixpkgs.nixlore.dev>
In-Reply-To: <583190.rc4502378769@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.rc4502378769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4586780920
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum-plugins/package.nix b/pkgs/by-name/ma/magnum-plugins/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +    (lib.cmakeBool "MAGNUM_WITH_PNGIMPORTER" withPngImporter)
> +    (lib.cmakeBool "MAGNUM_WITH_PRIMITIVEIMPORTER" withPrimitiveImporter)
> +    (lib.cmakeBool "MAGNUM_WITH_STANFORDIMPORTER" withStanfordImporter)
> +    (lib.cmakeBool "MAGNUM_WITH_STBIMAGECONVERTER" withStbImageConverter)
> +    (lib.cmakeBool "MAGNUM_WITH_STBIMAGEIMPORTER" withStbImageImporter)
> +    (lib.cmakeBool "MAGNUM_WITH_STBTRUETYPEFONT" withStbTrueTypeFont)
> +    (lib.cmakeBool "MAGNUM_WITH_STBVORBISAUDIOIMPORTER" withStbVorbisAudioImporter)
> +    (lib.cmakeBool "MAGNUM_WITH_UVIMAGECONVERTER" withUvImageConverter)

Good way to catch them early at least, thanks for the quick fixes!
