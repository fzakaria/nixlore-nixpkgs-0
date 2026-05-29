From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tranquil-pds: init at 0.6.3, tranquil-pds-frontend: init at 0.6.3, nixos/tranquil-pds: init module; nixosTests.tranquil-pds: init
Date: Fri, 29 May 2026 18:00:32 +0000
Message-ID: <525658.rc3326088232@nixpkgs.nixlore.dev>
In-Reply-To: <525658.patch.564795482d23@nixpkgs.nixlore.dev>
References: <525658@nixpkgs.nixlore.dev> <525658.patch.564795482d23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525658#discussion_r3326088232
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tranquil-pds.nix b/nixos/modules/services/web-apps/tranquil-pds.nix
> @@ -0,0 +1,262 @@
> [...]
> +    enable = lib.mkEnableOption "tranquil-pds AT Protocol personal data server";
> +
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.tranquil-pds;
> +      defaultText = lib.literalExpression "pkgs.tranquil-pds";
> +      description = "The tranquil-pds package to use";
> +    };

```suggestion
    package = mkPackageOption pkgs "tranquil-pds" { };
```
