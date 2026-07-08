From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nanobot: init at 0.4.2
Date: Wed, 08 Jul 2026 02:48:00 +0000
Message-ID: <538524.rc3540904482@nixpkgs.nixlore.dev>
In-Reply-To: <538524.rc3535162831@nixpkgs.nixlore.dev>
References: <538524@nixpkgs.nixlore.dev> <538524.rc3535162831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538524#discussion_r3540904482
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nanobot.nix b/nixos/modules/services/misc/nanobot.nix
> @@ -0,0 +1,148 @@
> [...]
> +        merged on top of the {option}`services.nanobot.host` and
> +        {option}`services.nanobot.port` gateway settings.
> +        See <https://github.com/HKUDS/nanobot/blob/main/docs/configuration.md>
> +        for the available options (providers, model presets, channels, ...).
> +      '';
> +    };
> +
> +    environmentFile = lib.mkOption {

ok thanks for checking
