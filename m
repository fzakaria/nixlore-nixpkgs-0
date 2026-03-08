From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grocy: 4.5.0 -> 4.6.0
Date: Sun, 08 Mar 2026 14:36:51 +0000
Message-ID: <497612.rc2901917603@nixpkgs.nixlore.dev>
In-Reply-To: <497612.rc2900240628@nixpkgs.nixlore.dev>
References: <497612@nixpkgs.nixlore.dev> <497612.rc2900240628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497612#discussion_r2901917603
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grocy.nix b/nixos/modules/services/web-apps/grocy.nix
> @@ -149,9 +182,9 @@ in
> [...]
>        group = "nginx";
>  
> -      # PHP 8.2 and 8.3 are the only version which are supported/tested by upstream:
> -      # https://github.com/grocy/grocy/blob/v4.5.0/README.md#platform-support
> -      phpPackage = pkgs.php83;
> +      # PHP 8.5 (with SQLite 3.40+) is from now on the only supported runtime version.
> +      # https://github.com/grocy/grocy/releases/tag/v4.6.0
> +      phpPackage = pkgs.php85;

Yes.
