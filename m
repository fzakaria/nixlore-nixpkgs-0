From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Sun, 04 Oct 2026 18:01:54 +0000
Message-ID: <491344.rc4178715308@nixpkgs.nixlore.dev>
In-Reply-To: <491344.rc3670029807@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.rc3670029807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r4178715308
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vortex/package.nix b/pkgs/by-name/vo/vortex/package.nix
> @@ -0,0 +1,434 @@
> [...]
> +      --replace-fail \
> +        '"platforms": ["windows_amd64", "linux_amd64"]' \
> +        '"platforms": ["linux_amd64"]'
> +
> +    mkdir -p src/main/build/duckdb-extensions/v1.5.1/linux_amd64
> +    gzip -dc ${levelPivot} > src/main/build/duckdb-extensions/v1.5.1/linux_amd64/level_pivot.duckdb_extension
> +
> +    # This is equivalent to upstream's small, network-built .NET version probe.

Moved the explanation to [the `dotnetProbe` definition](https://github.com/NixOS/nixpkgs/blob/4d03b97ebc62118f88d90c5f2442ea9d79a5eb94/pkgs/by-name/vo/vortex/package.nix#L50-L54) and kept a short installation comment at its use site.

AI-assisted: OpenCode (Sol-6.1).
