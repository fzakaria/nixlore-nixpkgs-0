From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prst: init at 13.3
Date: Thu, 12 Mar 2026 05:36:43 +0000
Message-ID: <491908.rc2922408814@nixpkgs.nixlore.dev>
In-Reply-To: <491908.patch.739c33a313e7@nixpkgs.nixlore.dev>
References: <491908@nixpkgs.nixlore.dev> <491908.patch.739c33a313e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491908#discussion_r2922408814
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prst/package.nix b/pkgs/by-name/pr/prst/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-J+45JwkA/z3HmzO9J6RVVXutUAVSzOXDMkyUR3zSh9E=";
> +    fetchSubmodules = true;
> +  };
> +
> +  enableParallelBuilding = true;
> +
> +  buildInputs = [ gmp ];

You could add strictDeps set to true ?
