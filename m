From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atuin: add system-wide atuin program option
Date: Thu, 09 Apr 2026 07:48:59 +0000
Message-ID: <498887.rc3056268335@nixpkgs.nixlore.dev>
In-Reply-To: <498887.rc3055783852@nixpkgs.nixlore.dev>
References: <498887@nixpkgs.nixlore.dev> <498887.rc3055783852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498887#discussion_r3056268335
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/atuin.nix b/nixos/modules/programs/atuin.nix
> @@ -0,0 +1,215 @@
> [...]
> +        ({file}`/etc/atuin/config.toml`).
> +        Any existing Atuin configuration will be lost.
> +
> +        Enabling this is useful when adding settings for the first time
> +        because Atuin writes its default config file after every single
> +        shell command, which can make it difficult to manually remove.
> +      '';
> +    };

Oh, you're right! This option only makes sense in a home-manager setup. I'll remove it.
