From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rsshub: init module
Date: Wed, 18 Mar 2026 20:53:54 +0000
Message-ID: <495256.rc2956199207@nixpkgs.nixlore.dev>
In-Reply-To: <495256.patch.74b66f785b29@nixpkgs.nixlore.dev>
References: <495256@nixpkgs.nixlore.dev> <495256.patch.74b66f785b29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495256#discussion_r2956199207
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rsshub.nix b/nixos/modules/services/web-apps/rsshub.nix
> @@ -0,0 +1,121 @@
> [...]
> +      '';
> +      description = ''
> +        Environment variables for RSSHub.
> +        See <https://docs.rsshub.app/deploy/config> for available options.
> +      '';
> +    };
> +
> +    secretsFiles = lib.mkOption {

as far as i can tell i can see the naming convention for this to be `secrets` or `secretFiles`
