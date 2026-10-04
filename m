From: "vitto4" <vitto4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scholarsome: init at 1.2.0-unstable-2024-07-24, nixos/scholarsome: init
Date: Sun, 04 Oct 2026 15:06:44 +0000
Message-ID: <544112.rc4178183039@nixpkgs.nixlore.dev>
In-Reply-To: <544112.rc4160170164@nixpkgs.nixlore.dev>
References: <544112@nixpkgs.nixlore.dev> <544112.rc4160170164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544112#discussion_r4178183039
X-GitHub-Login: vitto4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/scholarsome.nix b/nixos/modules/services/web-apps/scholarsome.nix
> @@ -0,0 +1,281 @@
> [...]
> +      description = ''
> +        Path to an environment file loaded by Scholarsome.
> +        May be used for secrets that should not be included in the Nix store (e.g. `JWT_SECRET`, `SMTP_PASSWORD`, ...).
> +      '';
> +    };
> +
> +    settings = mkOption {
> +      type = types.attrsOf types.str;

Done ! Though I didn't declare any option (e.g. `SMTP_PORT` could've been type-checked to a port), because it would make them stand out in the documentation, even though they are optional ; so I thought it'd be confusing
