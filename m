From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ghostfolio: init
Date: Wed, 11 Nov 2026 07:55:53 +0000
Message-ID: <583440.rc4535343830@nixpkgs.nixlore.dev>
In-Reply-To: <583440.patch.60ddd7d4ebe4@nixpkgs.nixlore.dev>
References: <583440@nixpkgs.nixlore.dev> <583440.patch.60ddd7d4ebe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583440#discussion_r4535343830
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ghostfolio.nix b/nixos/modules/services/web-apps/ghostfolio.nix
> @@ -0,0 +1,229 @@
> [...]
> +          Either provide it via services.ghostfolio.environmentFiles or services.ghostfolio.settings.
> +        '';
> +      }
> +      {
> +        assertion = cfg.environmentFiles != [ ] || cfg.settings ? ACCESS_TOKEN_SALT;
> +        message = ''
> +          services.ghostfolio requires ACCESS_TOKEN_SALT to be set.
> +          Either provide it via services.ghostfolio.environmentFiles or services.ghostfolio.settings.

The same here.
