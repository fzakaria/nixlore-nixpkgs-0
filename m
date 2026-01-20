From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openarc: init at 1.3.0
Date: Tue, 20 Jan 2026 20:28:42 +0000
Message-ID: <479404.rc2709964584@nixpkgs.nixlore.dev>
In-Reply-To: <479404.patch.95f3d6da26f2@nixpkgs.nixlore.dev>
References: <479404@nixpkgs.nixlore.dev> <479404.patch.95f3d6da26f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479404#discussion_r2709964584
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openarc/package.nix b/pkgs/by-name/op/openarc/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  buildInputs = [
> +    jansson
> +    libidn2
> +    libmilter
> +    openssl
> +  ];
> +

```suggestion

env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-DBIND_8_COMPAT";

```
