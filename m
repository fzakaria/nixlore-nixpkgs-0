From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {catala,catala-lsp,catala-format}: Init at 1.0.0
Date: Fri, 21 Nov 2025 15:03:42 +0000
Message-ID: <451934.rc2550056823@nixpkgs.nixlore.dev>
In-Reply-To: <451934.rc2524051328@nixpkgs.nixlore.dev>
References: <451934@nixpkgs.nixlore.dev> <451934.rc2524051328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451934#discussion_r2550056823
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catala/package.nix b/pkgs/by-name/ca/catala/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +    visitors
> +    unionFind
> +    ninja
> +  ]
> +  ++ lib.optionals pythonSupport [
> +    (python3.withPackages(ps: with ps; [
> +      gmpy2
> +      dateutil

Done
