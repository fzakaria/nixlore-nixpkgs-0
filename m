From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Wed, 21 Jan 2026 17:46:44 +0000
Message-ID: <481927.rc2713677362@nixpkgs.nixlore.dev>
In-Reply-To: <481927.rc2712987636@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.rc2712987636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2713677362
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pdfding.nix b/nixos/modules/services/web-apps/pdfding.nix
> @@ -0,0 +1,459 @@
> [...]
> +      type = types.listOf types.str;
> +      description = "Command line arguments passed to Gunicorn server.";
> +      default = [
> +        "--workers=4"
> +        "--max-requests=1200"
> +        "--max-requests-jitter=50"
> +        "--log-level=error"
> +      ];

You mean via `services.pdfding.gunicorn.extraArgs = [ ... ]` in the config block below?
