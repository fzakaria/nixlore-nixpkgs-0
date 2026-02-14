From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dealii: init at 9.7.1
Date: Sat, 14 Feb 2026 17:30:42 +0000
Message-ID: <490423.rc2807709834@nixpkgs.nixlore.dev>
In-Reply-To: <490423.patch.5554b6d09006@nixpkgs.nixlore.dev>
References: <490423@nixpkgs.nixlore.dev> <490423.patch.5554b6d09006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490423#discussion_r2807709834
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dealii/package.nix b/pkgs/by-name/de/dealii/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hash = "sha256-hy7Z9DUcSv/k5UU5TOfYzCIEiKXBZZEUrRnJ7jN1gus=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ boost ];
> +
> +  enableParallelBuilding = true;

already a default: https://github.com/NixOS/nixpkgs/blob/cfd8eb7545910a3a26dd542e9b287a25746c89e1/pkgs/by-name/cm/cmake/setup-hook.sh#L108-L110
```suggestion
```
