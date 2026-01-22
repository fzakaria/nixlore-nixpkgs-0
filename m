From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Thu, 22 Jan 2026 10:12:40 +0000
Message-ID: <481927.rc2716216912@nixpkgs.nixlore.dev>
In-Reply-To: <481927.rc2712994780@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.rc2712994780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2716216912
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pdfding.nix b/nixos/modules/services/web-apps/pdfding.nix
> @@ -0,0 +1,459 @@
> [...]
> +        description = ''
> +          Automatic backup of important data to a MinIO instance.
> +
> +          When enabled and properly configured via environment variables,
> +          important data is periodically uploaded to the specified MinIO
> +          instance via cronjob.
> +        '';
> +      };

We could easily some other s3 probably. A friend of mine is working on a replacement but we need to do more testing with it for it to be ready for upstreaming.
