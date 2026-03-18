From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/goupile: init; goupile: init at 3.12.1
Date: Wed, 18 Mar 2026 14:40:18 +0000
Message-ID: <470416.rc2953912860@nixpkgs.nixlore.dev>
In-Reply-To: <470416.rc2953871718@nixpkgs.nixlore.dev>
References: <470416@nixpkgs.nixlore.dev> <470416.rc2953871718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470416#discussion_r2953912860
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/goupile.nix b/nixos/modules/services/web-apps/goupile.nix
> @@ -0,0 +1,149 @@
> [...]
> +    hostName = lib.mkOption {
> +      type = lib.types.str;
> +      default = "goupile";
> +      description = "Nginx service name for goupile service.";
> +    };
> +  };
> +  config = lib.mkIf cfg.enable (
> +    lib.mkMerge [

No, just using it for when I want to switch it to a modular service.
