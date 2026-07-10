From: "ZainKergaye" <ZainKergaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/isso: add secret file option
Date: Fri, 10 Jul 2026 21:59:12 +0000
Message-ID: <538141.rc3562216001@nixpkgs.nixlore.dev>
In-Reply-To: <538141.patch.aa15810a3974@nixpkgs.nixlore.dev>
References: <538141@nixpkgs.nixlore.dev> <538141.patch.aa15810a3974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538141#discussion_r3562216001
X-GitHub-Login: ZainKergaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/isso.nix b/nixos/modules/services/web-apps/isso.nix
> @@ -51,6 +53,16 @@ in
> [...]
>        };
> +
> +      secretFile = mkOption {
> +        type = types.nullOr types.str;
> +        default = null;
> +        description = ''
> +          A file containing secrets as environment variables that will be used in the configuration.
> +          See <https://isso-comments.de/docs/reference/server-config/#environment-variables> for details.

Same as above, just change to md link format
