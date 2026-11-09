From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qaul, qauld: init at 2.0.0-rc.6
Date: Mon, 09 Nov 2026 09:44:35 +0000
Message-ID: <549249.rc4511340484@nixpkgs.nixlore.dev>
In-Reply-To: <549249.patch.96d3bfe82c65@nixpkgs.nixlore.dev>
References: <549249@nixpkgs.nixlore.dev> <549249.patch.96d3bfe82c65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549249#discussion_r4511340484
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/qauld.nix b/nixos/modules/services/networking/qauld.nix
> @@ -0,0 +1,123 @@
> [...]
> +      description = ''
> +        Display name for the account created on first start.
> +        If null, qauld generates a name with a timestamp.
> +      '';
> +    };
> +
> +    dataDir = lib.mkOption {
> +      type = lib.types.path;

No need to change it but I've learned about `lib.types.externalPath` from @eljamm in https://github.com/NixOS/nixpkgs/pull/568938
