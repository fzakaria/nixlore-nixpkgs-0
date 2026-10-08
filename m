From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] redshift: drop and rename service to gammastep
Date: Thu, 08 Oct 2026 20:09:43 +0000
Message-ID: <569651.rc4223638705@nixpkgs.nixlore.dev>
In-Reply-To: <569651.rc4187506201@nixpkgs.nixlore.dev>
References: <569651@nixpkgs.nixlore.dev> <569651.rc4187506201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569651#discussion_r4223638705
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gammastep.nix b/nixos/modules/services/desktops/gammastep.nix
> @@ -87,14 +105,14 @@ in
> [...]
> -      example = "/bin/redshift-gtk";
> +      default = "/bin/gammastep";
> +      example = "/bin/gammastep-indicator";
>        description = ''
> -        Redshift executable to use within the package.
> +        Gammastep executable to use within the package.
>        '';
>      };

It would probably be nice/possible to drop the `"/bin/"` prefix here though? Curious your thoughts.
