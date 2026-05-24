From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: refactor option `capSysNice` using `lib.mkEnableOption`
Date: Sun, 24 May 2026 11:06:01 +0000
Message-ID: <523400.rc3294313629@nixpkgs.nixlore.dev>
In-Reply-To: <523400.rc3294311278@nixpkgs.nixlore.dev>
References: <523400@nixpkgs.nixlore.dev> <523400.rc3294311278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523400#discussion_r3294313629
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gamescope.nix b/nixos/modules/programs/gamescope.nix
> @@ -26,14 +26,7 @@ in
> [...]
> -      type = lib.types.bool;
> -      default = false;
> -      description = ''
> -        Add cap_sys_nice capability to the GameScope
> -        binary so that it may renice itself.
> -      '';
> -    };
> +    capSysNice = lib.mkEnableOption "cap_sys_nice capability on the GameScope binary so that it may renice itself";

a little indeed, but I didn't have any better inspiration 

do you have a suggestion?
