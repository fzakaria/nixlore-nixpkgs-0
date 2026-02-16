From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-post-build-hook-queue: init at 1.1.0
Date: Mon, 16 Feb 2026 06:02:40 +0000
Message-ID: <490792.rc2810805584@nixpkgs.nixlore.dev>
In-Reply-To: <490792.rc2810765328@nixpkgs.nixlore.dev>
References: <490792@nixpkgs.nixlore.dev> <490792.rc2810765328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490792#discussion_r2810805584
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-post-build-hook-queue/package.nix b/pkgs/by-name/ni/nix-post-build-hook-queue/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Nix post-build-hook queue";
> +    homepage = "https://github.com/newAM/nix-post-build-hook-queue";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.newam ];
> +  };

There's two binaries in this package, neither really fit as the main since they must be used together.  I would rather leave this out so binaries are called explicitly.
