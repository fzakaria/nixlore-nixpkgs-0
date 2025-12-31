From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/ncps: Add support for S3, PostgreSQL and Redis
Date: Wed, 31 Dec 2025 14:27:40 +0000
Message-ID: <475423.rc2655477224@nixpkgs.nixlore.dev>
In-Reply-To: <475423.patch.5ab49ddaa444@nixpkgs.nixlore.dev>
References: <475423@nixpkgs.nixlore.dev> <475423.patch.5ab49ddaa444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475423#discussion_r2655477224
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ncps.nix b/nixos/modules/services/networking/ncps.nix
> @@ -174,6 +208,80 @@ in
> [...]
> +                    type = lib.types.str;
> +                    description = ''
> +                      The path to a file containing only the access-key-id.
> +                    '';
> +                  };
> +
> +                  secretAccessKeyPath = lib.mkOption {
> +                    type = lib.types.str;

Ditto.
