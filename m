From: "v3rm1n0" <v3rm1n0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] omniroute: init at 3.8.53, add nixos module
Date: Wed, 11 Nov 2026 21:31:52 +0000
Message-ID: <548454.rc4543416188@nixpkgs.nixlore.dev>
In-Reply-To: <548454.rc4536579547@nixpkgs.nixlore.dev>
References: <548454@nixpkgs.nixlore.dev> <548454.rc4536579547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548454#discussion_r4543416188
X-GitHub-Login: v3rm1n0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/omniroute.nix b/nixos/modules/services/web-apps/omniroute.nix
> @@ -0,0 +1,125 @@
> [...]
> +        Useful for secrets.
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    services.omniroute.settings.DATA_DIR = dataDir;
> +

Ah ok, cuz I was confused in the beginning. The docs state that you can use the omniroute to launch Claude, for example, with the env injected directly. And my shell did not find the cli since I did not add the Programm to my packages but only enabled the service
