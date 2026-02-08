From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/authelia: add minimal working example for settings
Date: Sun, 08 Feb 2026 11:11:30 +0000
Message-ID: <488274.rc2779146508@nixpkgs.nixlore.dev>
In-Reply-To: <488274.patch.95380db4b7f7@nixpkgs.nixlore.dev>
References: <488274@nixpkgs.nixlore.dev> <488274.patch.95380db4b7f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488274#discussion_r2779146508
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/authelia.nix b/nixos/modules/services/security/authelia.nix
> @@ -297,24 +297,25 @@ in
>                default_2fa_method = "totp";
>                log.level = "debug";
>                server.disable_healthcheck = true;
> +
> +              # Minimal session configuration example
> +              session = {
> +                name = "authelia_session";

The `name`, `expiration`, and `inactivity` are optional and have default values (the ones you used). Also, in most cases, the default values are totally fine to be left as-is, so I would remove them from the example to keep it short

- https://www.authelia.com/configuration/session/introduction/
