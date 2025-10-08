From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/v2raya: add extraArgs option
Date: Wed, 08 Oct 2025 18:53:29 +0000
Message-ID: <440949.rc2414748812@nixpkgs.nixlore.dev>
In-Reply-To: <440949.patch.73b4f4f3457b@nixpkgs.nixlore.dev>
References: <440949@nixpkgs.nixlore.dev> <440949.patch.73b4f4f3457b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440949#discussion_r2414748812
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/v2raya.nix b/nixos/modules/services/networking/v2raya.nix
> @@ -21,6 +21,17 @@ in
>          example = "pkgs.xray";
>          extraDescription = "This is the package used for overriding the value of the `v2ray` attribute in the package set by `services.v2raya.package`.";
>        };
> +
> +      extraArgs = mkOption {
> +        description = "Extra command line arguments. see `v2raya --help` for more details.";
> +        type = lib.types.listOf lib.types.str;
> +        default = [ "--log-disable-timestamp" ];

```suggestion
        default = [ ];
```
