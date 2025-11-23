From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/documenso: init module
Date: Sun, 23 Nov 2025 04:21:56 +0000
Message-ID: <458221.rc2553764413@nixpkgs.nixlore.dev>
In-Reply-To: <458221.patch.7ce2f05b5072@nixpkgs.nixlore.dev>
References: <458221@nixpkgs.nixlore.dev> <458221.patch.7ce2f05b5072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458221#discussion_r2553764413
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/documenso.nix b/nixos/modules/services/web-apps/documenso.nix
> @@ -0,0 +1,204 @@
> [...]
> +
> +      seedDatabase = lib.mkOption {
> +        type = lib.types.bool;
> +        default = true;
> +        description = ''
> +          Whether to seed the database with initial users and teams and
> +          templates. If you set this to 'true' you can login after first
> +          install with `admin@documenso.com` and `password` as password.

That is really stupid to have those default credentials hardcoded. If we keep the manual we should absolutely mention that there.
