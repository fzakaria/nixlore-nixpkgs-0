From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/oo7-service: init
Date: Fri, 10 Jul 2026 03:07:49 +0000
Message-ID: <526624.rc3556128687@nixpkgs.nixlore.dev>
In-Reply-To: <526624.patch.d59ff0c996a7@nixpkgs.nixlore.dev>
References: <526624@nixpkgs.nixlore.dev> <526624.patch.d59ff0c996a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526624#discussion_r3556128687
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/oo7.nix b/nixos/modules/services/desktops/oo7.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +      serviceConfig = {
> +        ExecStart = lib.mkForce [
> +          "" # Clear upstream ExecStart to avoid a duplicate entry
> +          "${config.security.wrapperDir}/oo7-daemon"
> +        ];
> +      };
> +    };

Let's subsitute this in the package instead
