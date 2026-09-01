From: "hrenard" <hrenard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Tue, 01 Sep 2026 13:11:30 +0000
Message-ID: <552984.rc3904424445@nixpkgs.nixlore.dev>
In-Reply-To: <552984.rc3801512408@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev> <552984.rc3801512408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#discussion_r3904424445
X-GitHub-Login: hrenard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/aurral.nix b/nixos/modules/services/misc/aurral.nix
> @@ -0,0 +1,171 @@
> [...]
> +  options = {
> +    services.aurral = {
> +      enable = lib.mkEnableOption "Aurral is the Lidarr companion for self-hosted music discovery";
> +
> +      package = lib.mkPackageOption pkgs "aurral" { };
> +
> +      directories = lib.mkOption {
> +        type = lib.types.listOf lib.types.path;

I've decided to prefix all directories with `-` because the app will start and have internal checks.
