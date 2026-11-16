From: "name-tar-xz" <name-tar-xz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init dmemcg booster at 0.1.3
Date: Mon, 16 Nov 2026 16:26:37 +0000
Message-ID: <555970.rc4588418360@nixpkgs.nixlore.dev>
In-Reply-To: <555970.rc4517508288@nixpkgs.nixlore.dev>
References: <555970@nixpkgs.nixlore.dev> <555970.rc4517508288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555970#discussion_r4588418360
X-GitHub-Login: name-tar-xz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/dmemcg-booster.nix b/nixos/modules/services/games/dmemcg-booster.nix
> @@ -0,0 +1,37 @@
> [...]
> +let
> +  cfg = config.services.dmemcg-booster;
> +in
> +{
> +  options.services.dmemcg-booster = {
> +    enable = lib.mkEnableOption "Service for enabling and controlling dmem cgroup limits for boosting foreground games";
> +    package = lib.mkPackageOption pkgs "dmemcg-booster" { };
> +    type = lib.mkOption {

I haven't found any recommendations by upstream.
