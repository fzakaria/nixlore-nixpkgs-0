From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-sbx: init at 0.34.0
Date: Wed, 17 Jun 2026 18:19:06 +0000
Message-ID: <524195.rc3430518197@nixpkgs.nixlore.dev>
In-Reply-To: <524195.rc3430318617@nixpkgs.nixlore.dev>
References: <524195@nixpkgs.nixlore.dev> <524195.rc3430318617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524195#discussion_r3430518197
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-sbx/package.nix b/pkgs/by-name/do/docker-sbx/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +        hash = "sha256-wAfMhHlUDQlSQBxVbne0JT0JSR1Fzkp4gSjYVG4jrEM=";
> +      }
> +    else
> +      throw "Unsupported host platform ${stdenv.hostPlatform.system}";
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +

Do you know why the auto-detection fails on Darwin? Perhaps there's a more clear solution since `sourceRoot = "."` is confusing to me at least.
