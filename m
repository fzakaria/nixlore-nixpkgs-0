From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-rail: init at 0.7.0
Date: Mon, 15 Dec 2025 22:35:30 +0000
Message-ID: <470950.rc2621084513@nixpkgs.nixlore.dev>
In-Reply-To: <470950.patch.6e9d99ddd208@nixpkgs.nixlore.dev>
References: <470950@nixpkgs.nixlore.dev> <470950.patch.6e9d99ddd208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470950#discussion_r2621084513
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-rail/package.nix b/pkgs/by-name/ca/cargo-rail/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Graph-aware monorepo orchestration for Rust workspaces";
> +    mainProgram = "cargo-rail";
> +    homepage = "https://github.com/loadingalias/cargo-rail";
> +    changelog = "https://github.com/loadingalias/cargo-rail/releases/tag/v${version}";
> +    license = lib.licenses.mit;

```suggestion
    license = lib.licenses.mit;
    platforms = lib.platforms.unix;
```
