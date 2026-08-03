From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dispatcharr: init at 0.28.2
Date: Mon, 03 Aug 2026 11:10:56 +0000
Message-ID: <548530.rc3703377471@nixpkgs.nixlore.dev>
In-Reply-To: <548530.rc3700549957@nixpkgs.nixlore.dev>
References: <548530@nixpkgs.nixlore.dev> <548530.rc3700549957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548530#discussion_r3703377471
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dispatcharr/package.nix b/pkgs/by-name/di/dispatcharr/package.nix
> @@ -0,0 +1,186 @@
> [...]
> +    inherit (finalAttrs) src postPatch;
> +    sourceRoot = "${finalAttrs.src.name}/frontend";
> +    fetcherVersion = 2;
> +    hash = "sha256-tKoGN206EYu5zG+L7hjyMY9Y9zbyH/pUrWN2y7dsvfQ=";
> +  };
> +
> +  npmDepsFetcherVersion = 2;
> +  makeCacheWritable = true;

Removed.
