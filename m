From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/ncps: Add support for S3, PostgreSQL and Redis
Date: Fri, 02 Jan 2026 08:49:31 +0000
Message-ID: <475423.rc2657082230@nixpkgs.nixlore.dev>
In-Reply-To: <475423.rc2655478679@nixpkgs.nixlore.dev>
References: <475423@nixpkgs.nixlore.dev> <475423.rc2655478679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475423#discussion_r2657082230
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ncps.nix b/nixos/modules/services/networking/ncps.nix
> @@ -174,6 +208,80 @@ in
> [...]
> +                  useSSL = lib.mkOption {
> +                    type = lib.types.bool;
> +                    default = true;
> +                    description = ''
> +                      Use SSL/TLS for S3 connection (default: true). The value
> +                      is ignored if endpoint starts with a scheme (http:// or
> +                      https://).
> +                    '';

ditto...
