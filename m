From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {catala,catala-lsp,catala-format}: Init at 1.0.0
Date: Fri, 07 Nov 2025 10:31:55 +0000
Message-ID: <451934.rc2502674926@nixpkgs.nixlore.dev>
In-Reply-To: <451934.rc2441509986@nixpkgs.nixlore.dev>
References: <451934@nixpkgs.nixlore.dev> <451934.rc2441509986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451934#discussion_r2502674926
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catala/package.nix b/pkgs/by-name/ca/catala/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    ocamlPackages.cpdf
> +    ocamlPackages.otoml
> +    ocamlPackages.dates_calc
> +    ocamlPackages.visitors
> +    ocamlPackages.unionFind
> +
> +    python3
> +    python3Packages.gmpy2

Required in runtime, i add condition "pythonSupport"
