From: "hrenard" <hrenard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Sun, 06 Sep 2026 13:57:49 +0000
Message-ID: <552984.rc3944156812@nixpkgs.nixlore.dev>
In-Reply-To: <552984.rc3938827528@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev> <552984.rc3938827528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#discussion_r3944156812
X-GitHub-Login: hrenard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/aurral.nix b/nixos/modules/services/misc/aurral.nix
> @@ -0,0 +1,177 @@
> [...]
> +          TRUST_PROXY = "true";
> +        };
> +        description = ''
> +          Environment variables passed to the service.
> +        '';
> +      };
> +
> +      environmentFile = lib.mkOption {

I'm not sure what's the guideline for this, I see modules doing either... It's mostly to pass a secret file.
