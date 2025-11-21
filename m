From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sylkserver: init module
Date: Fri, 21 Nov 2025 07:14:37 +0000
Message-ID: <463656.rc2548775446@nixpkgs.nixlore.dev>
In-Reply-To: <463656.rc2548764340@nixpkgs.nixlore.dev>
References: <463656@nixpkgs.nixlore.dev> <463656.rc2548764340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463656#discussion_r2548775446
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sylkserver/default.nix b/nixos/modules/services/networking/sylkserver/default.nix
> @@ -0,0 +1,188 @@
> [...]
> +        default = { };
> +        description = "SylkServer configuration files.";
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    # TODO: dynmic user?

I'd like to explore the possibility of this at some point. In the meantime, I think having a note that explains why this is not possible, yet, is pretty valuable.
