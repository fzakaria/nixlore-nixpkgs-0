From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] qt5.qtwebengine: drop
Date: Sat, 25 Apr 2026 20:48:28 +0000
Message-ID: <480196.rc3142549204@nixpkgs.nixlore.dev>
In-Reply-To: <480196.patch.0dcbfd038c9a@nixpkgs.nixlore.dev>
References: <480196@nixpkgs.nixlore.dev> <480196.patch.0dcbfd038c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196#discussion_r3142549204
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -362,6 +362,9 @@ mapAliases {
>    openai-triton-no-cuda = throw "'openai-triton-no-cuda' has been renamed to/replaced by 'triton-no-cuda'"; # Converted to throw 2025-10-29
>    openbabel-bindings = openbabel; # added 2025-09-17
>    opsdroid_get_image_size = throw "'opsdroid_get_image_size' has been renamed to/replaced by 'opsdroid-get-image-size'"; # Converted to throw 2025-10-29
> +  orange3 = throw "'orange3' has been removed as it was unmaintained and depended on qt5 webengine"; # Added 2026-02-10
> +  orange-canvas-core = throw "'orange-canvas-core' has been removed as it was unmaintained unused outside orange3"; # Added 2026-02-10

'it was unmaintained unused outside orange3'
sounds like there's something missing here? 'unmaintained and unused'?
