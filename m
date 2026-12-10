From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] keeper-commander: init at 18.1.12
Date: Thu, 10 Dec 2026 07:48:11 +0000
Message-ID: <599253.rc4869090928@nixpkgs.nixlore.dev>
In-Reply-To: <599253.patch.99e6003998b2@nixpkgs.nixlore.dev>
References: <599253@nixpkgs.nixlore.dev> <599253.patch.99e6003998b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599253#discussion_r4869090928
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210074811.x1pfB0IAMYurS_5YfWjcCvRN5pYqFQxUEY7Y3Pdxd9c@z>

> diff --git a/pkgs/development/python-modules/keeper-secrets-manager-core/default.nix b/pkgs/development/python-modules/keeper-secrets-manager-core/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    hash = "sha256-Yz0wv3X0F65vDRvIuQbLn1gVJnZI30t+ctPqxCNoIzA=";
> +  };
> +
> +  sourceRoot = "${finalAttrs.src.name}/sdk/python/core";
> +
> +  build-system = [ setuptools ];
> +
> +  pythonRelaxDeps = [ "urllib3" ];

In that case, you should either add a comment explaining why the dependency needs to be relaxed, or provide a patch file. You simply cannot relax dependencies without providing any explanation.
