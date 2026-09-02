From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hindsight-api: init at 0.8.4
Date: Wed, 02 Sep 2026 01:36:02 +0000
Message-ID: <544604.rc3909958011@nixpkgs.nixlore.dev>
In-Reply-To: <544604.patch.f2fb02908233@nixpkgs.nixlore.dev>
References: <544604@nixpkgs.nixlore.dev> <544604.patch.f2fb02908233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544604#discussion_r3909958011
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hindsight-api-slim/default.nix b/pkgs/development/python-modules/hindsight-api-slim/default.nix
> @@ -0,0 +1,260 @@
> [...]
> +      description = "Semantic agent memory API server with retain, recall and reflect operations";
> +      homepage = "https://github.com/vectorize-io/hindsight";
> +      license = lib.licenses.mit;
> +      maintainers = [ lib.maintainers.gdifolco ];
> +      # mainProgram omitted: slim ships four console scripts
> +      # (hindsight-api/worker/local-mcp/admin) with no unambiguous main binary.
> +      # The user-facing `hindsight-api` command is surfaced identically by the
> +      # hindsight-api meta-package, which declares mainProgram = "hindsight-api".

```suggestion
      # mainProgram omitted: slim ships four console scripts
```

This is maybe one of example of maybe a reasonable comment, and it's 3 lines too much information.
