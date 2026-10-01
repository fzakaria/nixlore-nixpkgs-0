From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scholarsome: init at 1.2.0-unstable-2024-07-24, nixos/scholarsome: init
Date: Thu, 01 Oct 2026 19:12:03 +0000
Message-ID: <544112.rc4159431197@nixpkgs.nixlore.dev>
In-Reply-To: <544112.patch.c77e8c5dd768@nixpkgs.nixlore.dev>
References: <544112@nixpkgs.nixlore.dev> <544112.patch.c77e8c5dd768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544112#discussion_r4159431197
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/scholarsome.nix b/nixos/modules/services/web-apps/scholarsome.nix
> @@ -0,0 +1,281 @@
> [...]
> +        SMTP_HOST = "localhost";
> +        SMTP_PORT = "25";
> +      };
> +      description = ''
> +        Additional environment variables passed to Scholarsome.
> +
> +        See the [documentation](https://web.archive.org/web/20260531111936if_/https://scholarsome.com/handbook/installation/installing/#:~:text=Docker%20Environment%20Variables) for the full list of supported variables.
> +        Prefer {option}`environmentFile` for secrets, to avoid storing them in the Nix store.

```suggestion
        Prefer [](#opt-services.scholarsome.environmentFile) for secrets, to avoid storing them in the Nix store.
```
