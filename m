From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grocy: 4.5.0 -> 4.6.0
Date: Mon, 09 Mar 2026 19:32:56 +0000
Message-ID: <497612.rc2907515037@nixpkgs.nixlore.dev>
In-Reply-To: <497612.rc2904418417@nixpkgs.nixlore.dev>
References: <497612@nixpkgs.nixlore.dev> <497612.rc2904418417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497612#discussion_r2907515037
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grocy.nix b/nixos/modules/services/web-apps/grocy.nix
> @@ -119,6 +119,37 @@ in
> [...]
> +        default = "";
> +        description = ''
> +          These lines go at the end of config.php verbatim.
> +        '';
> +        example = ''
> +          Setting('FEATURE_FLAG_RECIPES', false);
> +          Setting('FEATURE_FLAG_STOCK_PRODUCT_FREEZING', false);
> +        '';

oh sure I can! it was just more settings so it seemed to fit there but happy to move it one level up.
