From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Wed, 04 Nov 2026 15:55:47 +0000
Message-ID: <583190.rc4469864512@nixpkgs.nixlore.dev>
In-Reply-To: <583190.rc4468710170@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.rc4468710170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4469864512
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum-examples/package.nix b/pkgs/by-name/ma/magnum-examples/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +      prop = (
> +        [
> +          magnumWithPlugins
> +        ]
> +        ++ lib.optional withBox2dExample box2d
> +      );
> +    in
> +    builtins.trace "magnum-examples: propagatedBuildInputs: ${toString prop}" prop;

Ultimately yes, this is in a wip commit, I'm still a bit unsure about this.
