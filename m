From: "orzklv" <orzklv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e-imzo-manager: init at 0.1.1
Date: Mon, 18 Aug 2025 09:58:26 +0000
Message-ID: <433895.rc2281915864@nixpkgs.nixlore.dev>
In-Reply-To: <433895.rc2280644952@nixpkgs.nixlore.dev>
References: <433895@nixpkgs.nixlore.dev> <433895.rc2280644952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433895#discussion_r2281915864
X-GitHub-Login: orzklv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e-/e-imzo-manager/package.nix b/pkgs/by-name/e-/e-imzo-manager/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    tag = finalAttrs.version;
> +    hash = "sha256-uDaqkz2VDvqTgi+k8EGGKjLkjoH93xXHQcgUc1NVo30=";
> +  };
> +
> +  cargoDeps =
> +    with finalAttrs;
> +    rustPlatform.fetchCargoVendor {
> +      inherit pname version src;

Done! Thank you very much :D
