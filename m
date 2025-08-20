From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/zcfan: init
Date: Wed, 20 Aug 2025 01:02:06 +0000
Message-ID: <433230.rc2286726890@nixpkgs.nixlore.dev>
In-Reply-To: <433230.rc2281453748@nixpkgs.nixlore.dev>
References: <433230@nixpkgs.nixlore.dev> <433230.rc2281453748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433230#discussion_r2286726890
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/zcfan.nix b/nixos/modules/services/hardware/zcfan.nix
> @@ -0,0 +1,59 @@
> [...]
> +        description = ''
> +          Optional lines added verbatim to the configuration file.
> +          Before changing this, read the {manpage}`zcfan(1)`
> +          and project's readme at
> +          https://github.com/cdown/zcfan/tree/master?tab=readme-ov-file#usage
> +        '';
> +      };
> +    };

I think I'll make settings to be defined in Nix, and I'll create extraConfig for lines instead
