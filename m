From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Wed, 01 Jul 2026 06:11:39 +0000
Message-ID: <442904.rc3503640163@nixpkgs.nixlore.dev>
In-Reply-To: <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r3503640163
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/portmaster.nix b/nixos/modules/services/networking/portmaster.nix
> @@ -0,0 +1,759 @@
> [...]
> +        Per-application profiles are managed by {option}`managedProfiles`.
> +
> +        Merge order is recursive and later inputs win: this option,
> +        {option}`settingsFile`, then {option}`secretsFile`.
> +
> +        Do not put secrets here; values are stored in the Nix store. Use
> +        {option}`secretsFile` instead.
> +      '';

possibly add a link to `https://github.com/safing/portmaster/blob/v2.1.19/base/config/basic_config.go#L10-L96` (didn't find anything better) so that the user can find out all of them? upstream issue since it's not documented anywhere but this is still better than nothing
