From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atuin: add system-wide atuin program option
Date: Wed, 08 Apr 2026 21:27:37 +0000
Message-ID: <498887.rc3054273637@nixpkgs.nixlore.dev>
In-Reply-To: <498887.rc3051171075@nixpkgs.nixlore.dev>
References: <498887@nixpkgs.nixlore.dev> <498887.rc3051171075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498887#discussion_r3054273637
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/atuin.nix b/nixos/modules/programs/atuin.nix
> @@ -0,0 +1,234 @@
> [...]
> +        ({file}`$XDG_CONFIG_HOME/atuin/config.toml`).
> +        Any existing Atuin configuration will be lost.
> +
> +        Enabling this is useful when adding settings for the first time
> +        because Atuin writes its default config file after every single
> +        shell command, which can make it difficult to manually remove.
> +      '';
> +    };

Well spotted. Fixed.
