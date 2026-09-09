From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Wed, 09 Sep 2026 02:51:35 +0000
Message-ID: <552103.rc3964199222@nixpkgs.nixlore.dev>
In-Reply-To: <552103.rc3957983027@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.rc3957983027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r3964199222
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/default.nix b/nixos/modules/services/mail/stalwart/default.nix
> @@ -0,0 +1,414 @@
> [...]
> +    };
> +
> +    environmentFile = lib.mkOption {
> +      description = ''
> +        Path to a file containing extra Stalwart environment variables in the systemd `EnvironmentFile` format.
> +        Refer to the [documentation](https://stalw.art/docs/configuration/environment-variables/) for config options.
> +
> +        This can be used to pass secrets and basic config to Stalwart without putting them in the Nix store.

that is a good point, thank you!
