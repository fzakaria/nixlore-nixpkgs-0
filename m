From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Wed, 05 Aug 2026 08:40:17 +0000
Message-ID: <547171.rc3719163092@nixpkgs.nixlore.dev>
In-Reply-To: <547171.patch.15105385bc2e@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.patch.15105385bc2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3719163092
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-secrets/package.nix b/pkgs/by-name/ni/nixos-secrets/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  passthru.tests = {
> +    inherit (nixosTests)
> +      nixos-vars-basic-generators
> +      ;
> +  };
> +

a meta attribute would be mandatory as well (you can add yourself and me as maintainers)
