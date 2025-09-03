From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hedgedoc: add configureNginx option
Date: Wed, 03 Sep 2025 08:29:32 +0000
Message-ID: <427898.rc2318196831@nixpkgs.nixlore.dev>
In-Reply-To: <427898.rc2317943108@nixpkgs.nixlore.dev>
References: <427898@nixpkgs.nixlore.dev> <427898.rc2317943108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427898#discussion_r2318196831
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -249,10 +255,32 @@ in
> [...]
> +    services = {
> +      hedgedoc.settings = {
> +        defaultNotePath = lib.mkDefault "${cfg.package}/share/hedgedoc/public/default.md";
> +        docsPath = lib.mkDefault "${cfg.package}/share/hedgedoc/public/docs";
> +        viewPath = lib.mkDefault "${cfg.package}/share/hedgedoc/public/views";
> +      };
> +
> +      nginx = lib.mkIf cfg.configureNginx.enable {

Or I can do it from my phone 😂

https://github.com/NixOS/nixpkgs/pull/439781

Thanks for catching that. Betty embarrassing.
