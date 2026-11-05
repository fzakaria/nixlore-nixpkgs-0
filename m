From: "mosra" <mosra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Thu, 05 Nov 2026 21:03:56 +0000
Message-ID: <583190.rc4486040598@nixpkgs.nixlore.dev>
In-Reply-To: <583190.patch.15095cc184f3@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.patch.15095cc184f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4486040598
X-GitHub-Login: mosra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum/package.nix b/pkgs/by-name/ma/magnum/package.nix
> @@ -0,0 +1,179 @@
> [...]
> +  # build against the default magnum derivation. These are not incredibly heavy dependencies,
> +  # so it should be light enough
> +  #
> +  # keep-sorted start case=no numeric=no block=yes
> +  buildDeprecated ? false,
> +  withAnyImageImporter ? true,
> +  withAnySceneImporter ? true,
> +  withAssimpImporter ? true,

`withAssimpImporter` and `withStbImageImporter` are options only in `magnum-plugins`, not in the core `magnum` repository. (Sorry in case I'm misunderstanding what's being done here.)
