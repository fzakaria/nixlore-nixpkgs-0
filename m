From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/ncps: Add support for S3, PostgreSQL and Redis
Date: Fri, 09 Jan 2026 07:16:47 +0000
Message-ID: <475423.rc2675113623@nixpkgs.nixlore.dev>
In-Reply-To: <475423.rc2655476981@nixpkgs.nixlore.dev>
References: <475423@nixpkgs.nixlore.dev> <475423.rc2655476981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475423#discussion_r2675113623
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ncps.nix b/nixos/modules/services/networking/ncps.nix
> @@ -174,6 +208,80 @@ in
> [...]
> +                    default = null;
> +                    description = ''
> +                      The S3 region.
> +                    '';
> +                  };
> +
> +                  accessKeyIdPath = lib.mkOption {
> +                    type = lib.types.str;

This is now addressed.
