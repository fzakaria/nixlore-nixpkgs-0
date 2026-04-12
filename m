From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/torrserver: init module
Date: Sun, 12 Apr 2026 21:23:17 +0000
Message-ID: <496739.rc3070190884@nixpkgs.nixlore.dev>
In-Reply-To: <496739.patch.21e771a73b77@nixpkgs.nixlore.dev>
References: <496739@nixpkgs.nixlore.dev> <496739.patch.21e771a73b77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496739#discussion_r3070190884
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/torrserver.nix b/nixos/modules/services/torrent/torrserver.nix
> @@ -0,0 +1,188 @@
> [...]
> +      description = "Enable HTTPS for web server";
> +    };
> +
> +    sslPort = lib.mkOption {
> +      type = lib.types.nullOr lib.types.port;
> +      default = null;
> +      description = "HTTPS port. Null uses previous DB value or default 8091";
> +    };

```suggestion
    sslPort = lib.mkOption {
      type = lib.types.port;
      default = 8091;
      description = "HTTPS port to use";
    };
```
