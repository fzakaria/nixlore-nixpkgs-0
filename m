From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services/service: add flags, flagFormat
Date: Mon, 20 Apr 2026 18:32:28 +0000
Message-ID: <509595.rc3112845445@nixpkgs.nixlore.dev>
In-Reply-To: <509595.rc3112793446@nixpkgs.nixlore.dev>
References: <509595@nixpkgs.nixlore.dev> <509595.rc3112793446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509595#discussion_r3112845445
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/service.nix b/lib/services/service.nix
> @@ -39,16 +41,118 @@ in
> [...]
> +      env = mkOption {
> +        type = types.attrsOf types.str;
> +        default = { };
> +        example = lib.literalExpression ''
> +          {
> +                    FOO = "bar";
> +                    DATABASE_URL = "postgres://localhost/mydb";
> +                  }'';

Tabs maybe?
