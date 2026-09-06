From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Sun, 06 Sep 2026 20:54:15 +0000
Message-ID: <461159.rc3945239007@nixpkgs.nixlore.dev>
In-Reply-To: <461159.patch.3b5885212231@nixpkgs.nixlore.dev>
References: <461159@nixpkgs.nixlore.dev> <461159.patch.3b5885212231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461159#discussion_r3945239007
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vpp.nix b/nixos/modules/services/networking/vpp.nix
> @@ -0,0 +1,428 @@
> [...]
> +            "0000:01:00.0".name = "sfp0";
> +            "0000:01:00.1".name = "sfp1";
> +          };
> +        }
> +      '';
> +    };
> +
> +    settingsFile = lib.mkOption {

If it is not recommended to be used, I would rather remove it or make it internal.
