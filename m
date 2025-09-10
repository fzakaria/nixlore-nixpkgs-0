From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: XDG Base Directory Specification environment variables
Date: Wed, 10 Sep 2025 19:04:50 +0000
Message-ID: <432111.rc2337657715@nixpkgs.nixlore.dev>
In-Reply-To: <432111.rc2337633254@nixpkgs.nixlore.dev>
References: <432111@nixpkgs.nixlore.dev> <432111.rc2337633254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432111#discussion_r2337657715
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/directories.nix b/nixos/modules/config/xdg/directories.nix
> @@ -0,0 +1,49 @@
> [...]
> +            description = "Value of `$XDG_${name}_HOME` environment variable";
> +          };
> +      in
> +      {
> +        enable = lib.mkOption {
> +          type = lib.types.bool;
> +          default = lib.versionAtLeast config.system.stateVersion "25.11";
> +          defaultText = lib.literalExpression "lib.versionAtLeast·config.system.stateVersion·\"25.11\"";

Oops
