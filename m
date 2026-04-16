From: "Wekuz" <Wekuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unpackerr: init module
Date: Thu, 16 Apr 2026 11:05:52 +0000
Message-ID: <509954.rc3092709659@nixpkgs.nixlore.dev>
In-Reply-To: <509954.rc3092399515@nixpkgs.nixlore.dev>
References: <509954@nixpkgs.nixlore.dev> <509954.rc3092399515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509954#discussion_r3092709659
X-GitHub-Login: Wekuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/unpackerr.nix b/nixos/modules/services/misc/unpackerr.nix
> @@ -0,0 +1,144 @@
> [...]
> +      };
> +
> +      package = mkPackageOption pkgs "unpackerr" { };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.unpackerr = {

> Ah actually, I forget if one can override some of the `serviceConfig` attributes when using `systemd.packages`... That would preclude us from setting the configuration file or the environment varibles.

Sorry, I don't understand this.
