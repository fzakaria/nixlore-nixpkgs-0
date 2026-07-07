From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nanobot: init at 0.4.2
Date: Tue, 07 Jul 2026 13:43:23 +0000
Message-ID: <538524.rc3536927933@nixpkgs.nixlore.dev>
In-Reply-To: <538524.rc3535154461@nixpkgs.nixlore.dev>
References: <538524@nixpkgs.nixlore.dev> <538524.rc3535154461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538524#discussion_r3536927933
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nanobot.nix b/nixos/modules/services/misc/nanobot.nix
> @@ -0,0 +1,148 @@
> [...]
> +    };
> +
> +    environmentFile = lib.mkOption {
> +      type = types.nullOr types.path;
> +      default = null;
> +      example = "/run/secrets/nanobot";
> +      description = ''
> +        Environment file passed to the systemd service. Useful for injecting

Documented the `${VAR}` placeholder model in the `environmentFile` option description, with an `OPENAI_API_KEY` example.
