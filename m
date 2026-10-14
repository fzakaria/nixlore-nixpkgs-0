From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Wed, 14 Oct 2026 21:43:44 +0000
Message-ID: <535319.rc4276591012@nixpkgs.nixlore.dev>
In-Reply-To: <535319.rc4273112801@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.rc4273112801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r4276591012
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec/default.nix b/nixos/modules/services/security/crowdsec/default.nix
> @@ -0,0 +1,1019 @@
> [...]
> +
> +    autoUpdateService = lib.mkEnableOption "if `true` `cscli hub update` will be executed daily. See `https://docs.crowdsec.net/docs/cscli/cscli_hub_update/` for more information";
> +
> +    showDataDirBreakingChange = lib.mkOption {
> +      type = lib.types.bool;
> +      description = "Set it to `true` if the `BREAKING CHANGE: (...)` message for `/var/lib/crowdsec` should be displayed, otherwise not.";
> +      default = true;
> +    };

> I try to not be annoying ... but this is still here without having any effect. Please remove it too.

No worries. That's my mistake.... I just removed it now in a separate commit :+1:
