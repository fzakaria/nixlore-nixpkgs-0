From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii: 6.4.22 -> 6.5.8
Date: Thu, 16 Apr 2026 15:50:30 +0000
Message-ID: <497381.rc3094518198@nixpkgs.nixlore.dev>
In-Reply-To: <497381.patch.ccbb5545d0b3@nixpkgs.nixlore.dev>
References: <497381@nixpkgs.nixlore.dev> <497381.patch.ccbb5545d0b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497381#discussion_r3094518198
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
> @@ -13,13 +13,13 @@
> [...]
>      owner = "firefly-iii";
>      repo = "firefly-iii";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-i20D0/z6GA7pZYrWvRJ8tUlptNI5Cl/e9UY0hKg9SP8=";
> +    hash = "sha256-UI0iE3L7HZvd+oGWIz//CBp3RT6VQEByyEwkaZqNfdQ=";
>    };
>  
>    buildInputs = [ php84 ];

PHP needs to be updated. See manual update: #496916
