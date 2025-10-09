From: "Ratakor" <Ratakor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pmount: init module
Date: Thu, 09 Oct 2025 05:21:11 +0000
Message-ID: <439935.rc2415598017@nixpkgs.nixlore.dev>
In-Reply-To: <439935.rc2415530887@nixpkgs.nixlore.dev>
References: <439935@nixpkgs.nixlore.dev> <439935.rc2415530887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439935#discussion_r2415598017
X-GitHub-Login: Ratakor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/pmount.nix b/nixos/modules/programs/pmount.nix
> @@ -0,0 +1,44 @@
> [...]
> +      without requiring root privileges.
> +    '';
> +
> +    package = mkPackageOption pkgs "pmount" { };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];

I added it there for the man output.
