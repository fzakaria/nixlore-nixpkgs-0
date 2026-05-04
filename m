From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] daed: 1.0.0 -> 1.27.0, add nixos module and test
Date: Mon, 04 May 2026 17:14:59 +0000
Message-ID: <510895.rc3183212074@nixpkgs.nixlore.dev>
In-Reply-To: <510895.rc3180842388@nixpkgs.nixlore.dev>
References: <510895@nixpkgs.nixlore.dev> <510895.rc3180842388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510895#discussion_r3183212074
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/daed.nix b/nixos/modules/services/networking/daed.nix
> @@ -0,0 +1,137 @@
> [...]
> +      serviceConfig = {
> +        ExecStart = [
> +          ""
> +          "${lib.getExe cfg.package} run -c ${cfg.configDir} -l ${cfg.listen}"
> +        ];
> +        Environment = "DAE_LOCATION_ASSET=${cfg.assetsPath}";
> +      };
> +    };

The exposure level of daed.service has now dropped to 2.9.
