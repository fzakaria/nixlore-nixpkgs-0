From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/ncps: Add support for S3, PostgreSQL and Redis
Date: Wed, 31 Dec 2025 14:36:37 +0000
Message-ID: <475423.rc2655488054@nixpkgs.nixlore.dev>
In-Reply-To: <475423.patch.137d1e1830d8@nixpkgs.nixlore.dev>
References: <475423@nixpkgs.nixlore.dev> <475423.patch.137d1e1830d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475423#discussion_r2655488054
X-GitHub-Login: aciceri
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

Why `client01` if there is only one client?
