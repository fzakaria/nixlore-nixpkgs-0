From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init phrog package and displayManager module
Date: Thu, 08 Oct 2026 06:34:07 +0000
Message-ID: <558022.rc4215675203@nixpkgs.nixlore.dev>
In-Reply-To: <558022.rc4206775260@nixpkgs.nixlore.dev>
References: <558022@nixpkgs.nixlore.dev> <558022.rc4206775260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558022#discussion_r4215675203
X-GitHub-Login: marcusramberg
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

I tested, and it works with pkgs.stevia too (the default numeric keyboard is built into phrog, but when you push the keyboard button in the corner you get a different keyboard). Will update the packaging to reflect that.
