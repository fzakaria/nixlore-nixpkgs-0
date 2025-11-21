From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sylkserver: init module
Date: Fri, 21 Nov 2025 07:08:41 +0000
Message-ID: <463656.rc2548764340@nixpkgs.nixlore.dev>
In-Reply-To: <463656.patch.38dfd925ed2b@nixpkgs.nixlore.dev>
References: <463656@nixpkgs.nixlore.dev> <463656.patch.38dfd925ed2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463656#discussion_r2548764340
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sylkserver/default.nix b/nixos/modules/services/networking/sylkserver/default.nix
> @@ -0,0 +1,188 @@
> [...]
> +        default = { };
> +        description = "SylkServer configuration files.";
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    # TODO: dynmic user?

We can just not use dynamic user for now and remove the comments.  This is similar to sing-box.

```suggestion
    # TODO: dynamic user?
```
