From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Fri, 11 Sep 2026 07:33:36 +0000
Message-ID: <547171.rc3986890431@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3986890431
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-secrets/docs/03-store-backends.md b/pkgs/by-name/ni/nixos-secrets/docs/03-store-backends.md
> @@ -0,0 +1,118 @@
> [...]
> +  options.secrets.store = lib.mkOption {
> +    type = lib.types.attrsOf (
> +      lib.types.submodule {
> +        options.age.identity.host = lib.mkOption {
> +          default = config.secrets.age.identity.host;
> +          type = lib.types.oneOf [
> +            lib.types.str
> +            lib.types.path

maybe we should remove path from this example for it's unsafe nature?
