From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Mon, 20 Jul 2026 11:34:21 +0000
Message-ID: <543446.rc3613953119@nixpkgs.nixlore.dev>
In-Reply-To: <543446.rc3612908915@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev> <543446.rc3612908915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#discussion_r3613953119
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nushell.nix b/nixos/tests/nushell.nix
> @@ -0,0 +1,43 @@
> [...]
> +        plugins = [ pkgs.nushellPlugins.formats ];
> +        shellAliases = {
> +          ll = "ls -l";
> +        };
> +      };
> +    };
> +
> +  testScript = ''

@TLATER I updated both test files to be more useful. I didn't realize testing was getting overloaded though, so I can remove them. All they really do is check if nushell boots correctly and that the custom vendor-autoload works.
