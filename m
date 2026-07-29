From: "Lunitur" <Lunitur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Wed, 29 Jul 2026 15:03:51 +0000
Message-ID: <544393.rc3675520983@nixpkgs.nixlore.dev>
In-Reply-To: <544393.rc3636784870@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev> <544393.rc3636784870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#discussion_r3675520983
X-GitHub-Login: Lunitur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -0,0 +1,180 @@
> [...]
> +            user.isNormalUser || user.isSystemUser || user.uid != null
> +          );
> +        message = "services.moonshine.user refers to undeclared user '${cfg.user}'.";
> +      }
> +    ];
> +
> +    environment.systemPackages = [
> +      cfg.package

It isn't.
