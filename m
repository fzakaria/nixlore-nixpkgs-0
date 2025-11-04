From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/documenso: init module
Date: Tue, 04 Nov 2025 11:49:48 +0000
Message-ID: <458221.rc2490211953@nixpkgs.nixlore.dev>
In-Reply-To: <458221.patch.7ce2f05b5072@nixpkgs.nixlore.dev>
References: <458221@nixpkgs.nixlore.dev> <458221.patch.7ce2f05b5072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458221#discussion_r2490211953
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/documenso.nix b/nixos/modules/services/web-apps/documenso.nix
> @@ -0,0 +1,204 @@
> [...]
> +  cfg = config.services.documenso;
> +in
> +{
> +  options.services.documenso = {
> +
> +    enable = lib.mkEnableOption "Documenso service";
> +
> +    package = lib.mkOption {

There is a convenient abstraction for this, mkpackage or something in the like. In the metro right now, let me know if you cant find it and ill search jt for you.
