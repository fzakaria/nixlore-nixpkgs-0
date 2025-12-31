From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/ncps: Add support for S3, PostgreSQL and Redis
Date: Wed, 31 Dec 2025 14:30:05 +0000
Message-ID: <475423.rc2655480333@nixpkgs.nixlore.dev>
In-Reply-To: <475423.patch.5ab49ddaa444@nixpkgs.nixlore.dev>
References: <475423@nixpkgs.nixlore.dev> <475423.patch.5ab49ddaa444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475423#discussion_r2655480333
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ncps.nix b/nixos/modules/services/networking/ncps.nix
> @@ -190,6 +298,44 @@ in
> [...]
> +
> +          responseHeaderTimeout = lib.mkOption {
> +            type = lib.types.nullOr lib.types.str;
> +            default = null;
> +            description = ''
> +              Timeout for waiting for upstream server's response headers (e.g., 3s, 5s, 10s).
> +            '';
> +          };

If I remember correctly there is an `example` field for `mkOption` that would render better in the docs instead of specifying example values in the description.
