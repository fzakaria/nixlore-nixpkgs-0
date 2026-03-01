From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rsshub: init module
Date: Sun, 01 Mar 2026 10:06:36 +0000
Message-ID: <495256.rc2868750904@nixpkgs.nixlore.dev>
In-Reply-To: <495256.patch.74b66f785b29@nixpkgs.nixlore.dev>
References: <495256@nixpkgs.nixlore.dev> <495256.patch.74b66f785b29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495256#discussion_r2868750904
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rsshub.nix b/nixos/modules/services/web-apps/rsshub.nix
> @@ -0,0 +1,143 @@
> [...]
> +
> +    port = lib.mkOption {
> +      type = lib.types.port;
> +      default = 1200;
> +      description = "Port on which RSSHub will listen.";
> +    };
> +
> +    listenAnyAddr = lib.mkEnableOption "Enable listen any address.";

Be aware of the definition of `lib.mkEnableOption`.

```suggestion
    listenAnyAddr = lib.mkEnableOption "listening on any address";
```
