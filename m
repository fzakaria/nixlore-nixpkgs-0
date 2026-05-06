From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/step-ca: add flag to enable debug logging
Date: Wed, 06 May 2026 23:00:14 +0000
Message-ID: <515081.rc3198022083@nixpkgs.nixlore.dev>
In-Reply-To: <515081.patch.7e7874d9f916@nixpkgs.nixlore.dev>
References: <515081@nixpkgs.nixlore.dev> <515081.patch.7e7874d9f916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515081#discussion_r3198022083
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -16,6 +16,15 @@ in
> [...]
> +        type = lib.types.bool;
> +        default = false;
> +        example = true;
> +        description = ''
> +          Sets the environment variable to run step-ca with debug logging by adding `STEPDEBUG = "1"` to
> +          {option}`systemd.services.step-ca.environment`.
> +        '';
> +      };

I am not sure we need that. You can literally set what is described here. Maybe we should instead add a general option to set any env.
