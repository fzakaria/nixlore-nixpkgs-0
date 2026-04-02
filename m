From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exo: 1.0.68 -> 1.0.69
Date: Thu, 02 Apr 2026 00:49:03 +0000
Message-ID: <504824.rc3025336062@nixpkgs.nixlore.dev>
In-Reply-To: <504824.patch.9c45817acc36@nixpkgs.nixlore.dev>
References: <504824@nixpkgs.nixlore.dev> <504824.patch.9c45817acc36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504824#discussion_r3025336062
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exo/package.nix b/pkgs/by-name/ex/exo/package.nix
> @@ -43,6 +43,22 @@ let
> [...]
> +        src = fetchFromGitHub {
> +          owner = "rltakashige";
> +          repo = "mlx-lm";
> +          rev = "leo/fix-deepseek-v32-indexer";
> +          hash = "sha256-sRMykX0hd15VF8tdO5MCjuVxkQvpjeluaS8U+wQvP4Q=";
> +        };
> +
> +        meta = old.meta // {

curious, why ?
