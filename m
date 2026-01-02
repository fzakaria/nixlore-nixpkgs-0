From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/ncps: Add support for S3, PostgreSQL and Redis
Date: Fri, 02 Jan 2026 08:43:37 +0000
Message-ID: <475423.rc2657075493@nixpkgs.nixlore.dev>
In-Reply-To: <475423.rc2655488054@nixpkgs.nixlore.dev>
References: <475423@nixpkgs.nixlore.dev> <475423.rc2655488054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475423#discussion_r2657075493
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ncps-storage-s3.nix b/nixos/tests/ncps-storage-s3.nix
> @@ -0,0 +1,140 @@
> [...]
> +          };
> +        };
> +      };
> +
> +      networking.firewall.allowedTCPPorts = [ 8501 ];
> +    };
> +
> +    client01 = {

That's true, I can change that...
