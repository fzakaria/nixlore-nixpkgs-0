From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: Add administration wrapper
Date: Sat, 12 Sep 2026 20:37:52 +0000
Message-ID: <543621.rc3997490107@nixpkgs.nixlore.dev>
In-Reply-To: <543621.patch.31d40a5345d7@nixpkgs.nixlore.dev>
References: <543621@nixpkgs.nixlore.dev> <543621.patch.31d40a5345d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543621#discussion_r3997490107
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -34,6 +40,16 @@ in
>  
>        package = mkPackageOption pkgs "navidrome" { };
>  
> +      adminWrapper = mkOption {

I don't think we need an option for that, most other admin wrappers also not have one.
