From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unified-memory-framework: init at 1.0.3
Date: Sun, 19 Oct 2025 19:46:40 +0000
Message-ID: <447643.rc2443462200@nixpkgs.nixlore.dev>
In-Reply-To: <447643.patch.1346c490888b@nixpkgs.nixlore.dev>
References: <447643@nixpkgs.nixlore.dev> <447643.patch.1346c490888b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447643#discussion_r2443462200
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unified-memory-framework/package.nix b/pkgs/by-name/un/unified-memory-framework/package.nix
> @@ -0,0 +1,165 @@
> [...]
> +  pkg-config,
> +  cudaPackages,
> +  useJemalloc ? true,
> +  config,
> +  cudaSupport ? config.cudaSupport,
> +  # TODO: Should a flag like config.levelZeroSupport be introduced, use that
> +  #       This flag is a bit of a bike-shedding name right now
> +  levelZeroSupport ? false,

Do we really need an option for that? Can't we just compile it in all the time?
