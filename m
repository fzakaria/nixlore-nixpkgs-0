From: "bct" <bct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinyauth: init at 5.0.1
Date: Sat, 03 Jan 2026 14:49:31 +0000
Message-ID: <476356.rc2658959453@nixpkgs.nixlore.dev>
In-Reply-To: <476356.patch.82f035f07779@nixpkgs.nixlore.dev>
References: <476356@nixpkgs.nixlore.dev> <476356.patch.82f035f07779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476356#discussion_r2658959453
X-GitHub-Login: bct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tinyauth.nix b/nixos/modules/services/security/tinyauth.nix
> @@ -0,0 +1,246 @@
> [...]
> +  options.services.tinyauth = {
> +    enable = mkEnableOption "Tinyauth server";
> +
> +    package = mkPackageOption pkgs "tinyauth" { };
> +
> +    environmentFile = mkOption {
> +      type = types.path;
> +      description = ''

~A link to the documentation would be nice: https://tinyauth.app/docs/reference/configuration#general~
Never mind, you did this on `settings`!
