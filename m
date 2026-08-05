From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Wed, 05 Aug 2026 08:09:01 +0000
Message-ID: <547171.rc3718979249@nixpkgs.nixlore.dev>
In-Reply-To: <547171.patch.042be5d876ef@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.patch.042be5d876ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3718979249
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-secrets/example/common/backend-age.nix b/pkgs/by-name/ni/nixos-secrets/example/common/backend-age.nix
> @@ -0,0 +1,197 @@
> [...]
> +      default = [ ];
> +      description = "Age public keys to encrypt to";
> +    };
> +
> +    identity.target = lib.mkOption {
> +      type = lib.types.oneOf [
> +        lib.types.str
> +        lib.types.path

maybe would be good to add a default here? something like /var/lib/nixos-vars/age.key?
