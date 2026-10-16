From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonshine: modernize package
Date: Fri, 16 Oct 2026 12:11:23 +0000
Message-ID: <560431.rc4294506686@nixpkgs.nixlore.dev>
In-Reply-To: <560431.r5547547372@nixpkgs.nixlore.dev>
References: <560431@nixpkgs.nixlore.dev> <560431.r5547547372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560431#discussion_r4294506686
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -26,77 +43,57 @@ in
> [...]
> +      defaultText = lib.literalExpression "config.users.users.<name>.uid";
> +      example = 1000;
> +      description = ''
> +        Numeric uid of {option}`services.moonshine.user`. This is used for the
> +        runtime directory and user systemd instance. Set it explicitly when
> +        the user's uid is not declared in the NixOS configuration.
>        '';
>      };

```suggestion
```
