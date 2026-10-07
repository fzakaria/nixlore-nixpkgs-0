From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init phrog package and displayManager module
Date: Wed, 07 Oct 2026 12:19:24 +0000
Message-ID: <558022.rc4206775260@nixpkgs.nixlore.dev>
In-Reply-To: <558022.patch.b254741691c1@nixpkgs.nixlore.dev>
References: <558022@nixpkgs.nixlore.dev> <558022.patch.b254741691c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558022#discussion_r4206775260
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/phrog.nix b/nixos/modules/services/display-managers/phrog.nix
> @@ -0,0 +1,117 @@
> [...]
> +        ''
> +        // {
> +          default = true;
> +        };
> +
> +      package = lib.mkPackageOption pkgs "squeekboard" { } // {
> +        description = "Package providing the `squeekboard` OSK binary.";
> +      };

Do you think it would be possible to use a different keyboard as well (such as stevia)?
