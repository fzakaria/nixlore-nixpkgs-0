From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sure: init nixos module
Date: Sat, 15 Aug 2026 15:41:45 +0000
Message-ID: <532586.rc3789673369@nixpkgs.nixlore.dev>
In-Reply-To: <532586.patch.ab07fe7308c0@nixpkgs.nixlore.dev>
References: <532586@nixpkgs.nixlore.dev> <532586.patch.ab07fe7308c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532586#discussion_r3789673369
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sure.nix b/nixos/modules/services/web-apps/sure.nix
> @@ -0,0 +1,581 @@
> [...]
> +      enable = lib.mkEnableOption "Sure, a personal finance app for everyone";
> +
> +      configureNginx = lib.mkOption {
> +        description = ''
> +          Configure nginx as a reverse proxy for Sure.
> +          Alternatively you can configure a reverse-proxy of your choice to serve these paths:
> +
> +          `/ -> ''${pkgs.sure}/public`

Please add and use a package option instead of using pkgs.sure directly.
