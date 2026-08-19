From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bulwark: init at 1.9.0, nixos/bulwark: init, nixos/tests/bulwark: add bulwark test
Date: Wed, 19 Aug 2026 21:03:46 +0000
Message-ID: <504200.rc3816700483@nixpkgs.nixlore.dev>
In-Reply-To: <504200.rc3811840129@nixpkgs.nixlore.dev>
References: <504200@nixpkgs.nixlore.dev> <504200.rc3811840129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504200#discussion_r3816700483
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
> @@ -0,0 +1,809 @@
> [...]
> +        ];
> +      };
> +
> +      environment = {
> +        ADMIN_CONFIG_DIR = toString (
> +          pkgs.linkFarm "bulwark-admin-config-dir" (
> +            {
> +              "config.json" = format.generate "config.json" (

Is there a convention on which settings to keep? I tried to include everything but I know that this might become difficult.
