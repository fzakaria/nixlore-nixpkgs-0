From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inventree-part-import: init at 1.9.2
Date: Thu, 19 Feb 2026 21:45:17 +0000
Message-ID: <485482.rc2830313908@nixpkgs.nixlore.dev>
In-Reply-To: <485482.rc2830280115@nixpkgs.nixlore.dev>
References: <485482@nixpkgs.nixlore.dev> <485482.rc2830280115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485482#discussion_r2830313908
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inventree-part-import/package.nix b/pkgs/by-name/in/inventree-part-import/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    version = "0.19.0";
> +    src = fetchFromGitHub {
> +      owner = "inventree";
> +      repo = "inventree-python";
> +      tag = "0.19.0";
> +      hash = "sha256-38VGCFoJ7i+oB2LuqRwi5joe7Nd/VKlhWEZnZAg8z10=";
> +    };
> +  });

No, the next release of that library introduces breaking changes that are explicitly not supported.

https://github.com/30350n/inventree-part-import/commit/56c42fac0bb384a7952a1c07c07c0d145b0e9e1e
