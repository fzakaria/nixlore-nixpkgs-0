From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Wed, 04 Nov 2026 15:56:49 +0000
Message-ID: <583190.rc4469876644@nixpkgs.nixlore.dev>
In-Reply-To: <583190.rc4468776863@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.rc4468776863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4469876644
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum-plugins/package.nix b/pkgs/by-name/ma/magnum-plugins/package.nix
> @@ -0,0 +1,194 @@
> [...]
> +  withDdsImporter ? false,
> +
> +  # works but gated by MAGNUM_BUILD_DEPRECATED, so we should drop it
> +  withOpenDdl ? false, # gated by MAGNUM_BUILD_DEPRECATED, I think we can drop it
> +  withCgltfImporter ? false, # gated by MAGNUM_BUILD_DEPRECATED, I think we can drop it
> +
> +  # fails and gated by MAGNUM_BUILD_DEPRECATED, definitely drop it
> +  withTinyGltfImporter ? false, # gated by MAGNUM_BUILD_DEPRECATED, I think we can drop it

I did not know about the history here, that settles it then ;)
