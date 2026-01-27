From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Tue, 27 Jan 2026 10:44:21 +0000
Message-ID: <481927.rc2731390399@nixpkgs.nixlore.dev>
In-Reply-To: <481927.rc2712994780@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.rc2712994780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2731390399
X-GitHub-Login: phanirithvij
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

Moved the test to use garage.
