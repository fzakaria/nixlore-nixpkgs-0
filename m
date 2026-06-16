From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plymouth: add showDelay option
Date: Tue, 16 Jun 2026 23:31:52 +0000
Message-ID: <532392.rc3424626249@nixpkgs.nixlore.dev>
In-Reply-To: <532392.rc3424557549@nixpkgs.nixlore.dev>
References: <532392@nixpkgs.nixlore.dev> <532392.rc3424557549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532392#discussion_r3424626249
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -68,7 +68,7 @@ let
>  
>    configFile = pkgs.writeText "plymouthd.conf" ''
>      [Daemon]
> -    ShowDelay=0
> +    ShowDelay=${cfg.showDelay}

Sorry, I had the wrong flake input when I tried to test earlier.  Just built fine now with this latest commit.

Edit: Also had to change `numbers.positive` to `numbers.nonnegative`.
