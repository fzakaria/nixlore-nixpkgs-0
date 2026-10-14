From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infrahub: init at 1.11.0
Date: Wed, 14 Oct 2026 20:33:59 +0000
Message-ID: <558140.rc4275963296@nixpkgs.nixlore.dev>
In-Reply-To: <558140.rc4066097109@nixpkgs.nixlore.dev>
References: <558140@nixpkgs.nixlore.dev> <558140.rc4066097109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558140#discussion_r4275963296
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/infrahub/package.nix b/pkgs/by-name/in/infrahub/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +  ];
> +  nativeBuildInputs = [
> +    makeWrapper
> +    python3Packages.pythonRelaxDepsHook
> +  ];
> +  pythonRelaxDeps = true;
> +
> +  passthru.frontend = frontend;

+1 on this. this package will be a pita to maintain if there isn't an auto update.
