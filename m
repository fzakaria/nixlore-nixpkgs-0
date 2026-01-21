From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Wed, 21 Jan 2026 17:50:44 +0000
Message-ID: <481927.rc2713690985@nixpkgs.nixlore.dev>
In-Reply-To: <481927.rc2712990642@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.rc2712990642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2713690985
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pdfding.nix b/nixos/modules/services/web-apps/pdfding.nix
> @@ -0,0 +1,459 @@
> [...]
> +
> +    database = {
> +      type = mkOption {
> +        type = types.enum [
> +          "sqlite"
> +          "postgres"
> +        ];
> +        default = "sqlite";

Not really, it is working fine for me as I've been using this module in my system for around a month.
