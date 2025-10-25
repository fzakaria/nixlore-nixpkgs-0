From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vecstore: init at 0.1.0-unstable-2026-09-01
Date: Sat, 25 Oct 2025 08:41:12 +0000
Message-ID: <454087.rc2462668015@nixpkgs.nixlore.dev>
In-Reply-To: <454087.patch.d3a89ecd8ef7@nixpkgs.nixlore.dev>
References: <454087@nixpkgs.nixlore.dev> <454087.patch.d3a89ecd8ef7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454087#discussion_r2462668015
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vecstore/package.nix b/pkgs/by-name/ve/vecstore/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  # Build only the server binary
> +  cargoBuildFlags = [ "--bin" "vecstore-server" ];
> +
> +  meta = with lib; {
> +    description = "High-performance embeddable vector database (100/100 feature matrix vs competitors) - HNSW, hybrid search, multi-language, production-ready";
> +    homepage = "https://github.com/PhilipJohnBasile/vecstore";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ philipjohnbasile ];

```suggestion
    maintainers = with lib.maintainers; [ philipjohnbasile ];
```
