From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kvrocks: init
Date: Tue, 11 Aug 2026 12:48:24 +0000
Message-ID: <511659.rc3758066505@nixpkgs.nixlore.dev>
In-Reply-To: <511659.rc3757240615@nixpkgs.nixlore.dev>
References: <511659@nixpkgs.nixlore.dev> <511659.rc3757240615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511659#discussion_r3758066505
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/kvrocks.nix b/nixos/modules/services/databases/kvrocks.nix
> @@ -0,0 +1,158 @@
> [...]
> +      openFirewall = lib.mkOption {
> +        type = lib.types.bool;
> +        default = false;
> +        description = "Whether to open the firewall for the kvrocks port.";
> +      };
> +    };
> +  };
> +

I prefer to make a new PR to support backup after this PR been merged.
