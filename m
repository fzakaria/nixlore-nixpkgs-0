From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Fri, 25 Jul 2025 14:42:03 +0000
Message-ID: <426875.rc2231294587@nixpkgs.nixlore.dev>
In-Reply-To: <426875.rc2218139657@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev> <426875.rc2218139657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#discussion_r2231294587
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,924 @@
> [...]
> +      default = "crowdsec";
> +    };
> +
> +    group = mkOption {
> +      type = types.str;
> +      description = "The group to run crowdsec as";
> +      default = "crowdsec";
> +    };

Do you mean as the default username? I'd prefer to stick to `crowdsec` here since it's also more intuitive in my opinion.
