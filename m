From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dispatcharr: init at 0.28.2
Date: Sun, 02 Aug 2026 23:09:43 +0000
Message-ID: <548530.rc3700549957@nixpkgs.nixlore.dev>
In-Reply-To: <548530.patch.9e7704c023fe@nixpkgs.nixlore.dev>
References: <548530@nixpkgs.nixlore.dev> <548530.patch.9e7704c023fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548530#discussion_r3700549957
X-GitHub-Login: diogotcorreia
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

I don't think we need this since we are using `fetchNpmDeps` instead.
