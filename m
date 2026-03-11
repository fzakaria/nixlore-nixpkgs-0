From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rsshub: init module
Date: Wed, 11 Mar 2026 07:38:47 +0000
Message-ID: <495256.rc2916487388@nixpkgs.nixlore.dev>
In-Reply-To: <495256.rc2911970653@nixpkgs.nixlore.dev>
References: <495256@nixpkgs.nixlore.dev> <495256.rc2911970653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495256#discussion_r2916487388
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rsshub.nix b/nixos/modules/services/web-apps/rsshub.nix
> @@ -0,0 +1,142 @@
> [...]
> +
> +    port = lib.mkOption {
> +      type = lib.types.port;
> +      default = 1200;
> +      description = "Port on which RSSHub will listen.";
> +    };
> +
> +    listenAnyAddr = lib.mkEnableOption "Listen any address";

if its part of the rsshub setting we could move it to a settings option inside submodule with default text and explaination
