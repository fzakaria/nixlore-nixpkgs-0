From: "crertel" <crertel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immichframe: init at 1.0.29.0, nixos/immichframe: init module
Date: Sat, 06 Dec 2025 22:13:46 +0000
Message-ID: <463563.rc2595587356@nixpkgs.nixlore.dev>
In-Reply-To: <463563.patch.20aa784406c4@nixpkgs.nixlore.dev>
References: <463563@nixpkgs.nixlore.dev> <463563.patch.20aa784406c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463563#discussion_r2595587356
X-GitHub-Login: crertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immichframe.nix b/nixos/modules/services/web-apps/immichframe.nix
> @@ -0,0 +1,137 @@
> [...]
> +        options and defaults.
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.immichframe =
> +      let

I don't know how to do it, but isn't this where we could add an assertion to make `ApiKey` and `ApiKeyFile` mutually exclusive?
