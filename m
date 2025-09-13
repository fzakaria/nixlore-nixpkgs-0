From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] toml11: 3.7.1 -> 4.4.0
Date: Sat, 13 Sep 2025 19:31:20 +0000
Message-ID: <442682.rc2346914366@nixpkgs.nixlore.dev>
In-Reply-To: <442682.rc2346901142@nixpkgs.nixlore.dev>
References: <442682@nixpkgs.nixlore.dev> <442682.rc2346901142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442682#discussion_r2346914366
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/toml11/package.nix b/pkgs/by-name/to/toml11/package.nix
> @@ -27,21 +32,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      - It provides exception-less parse function.
> +      - It supports complex type conversions from TOML values.
> +      - It allows customization of the types stored in toml::value.
> +      - It provides some extensions not present in the TOML language standard.
>      '';
>      license = licenses.mit;
> -    maintainers = with maintainers; [ ];
> +    maintainers = with lib.maintainers; [ cobalt ];

Fair point, I have removed the `with` statements.
