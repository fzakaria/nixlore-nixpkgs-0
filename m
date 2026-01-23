From: "cassandracomar" <cassandracomar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinnacle: init at 0.2.4
Date: Fri, 23 Jan 2026 23:35:36 +0000
Message-ID: <482695.rc2723182705@nixpkgs.nixlore.dev>
In-Reply-To: <482695.rc2722956260@nixpkgs.nixlore.dev>
References: <482695@nixpkgs.nixlore.dev> <482695.rc2722956260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482695#discussion_r2723182705
X-GitHub-Login: cassandracomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/pinnacle.nix b/nixos/modules/programs/wayland/pinnacle.nix
> @@ -0,0 +1,63 @@
> [...]
> +{
> +  options.programs.pinnacle = {
> +    enable = mkEnableOption "pinnacle";
> +    package = mkPackageOption pkgs "pinnacle" {
> +      default = "pinnacle";
> +      example = "pkgs.pinnacle";
> +      extraDescription = "package containing the pinnacle server binary";
> +    };

this is using `mkPackageOption`?
