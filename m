From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hindsight-api: init at 0.8.4
Date: Tue, 15 Sep 2026 18:12:42 +0000
Message-ID: <544604.rc4018772823@nixpkgs.nixlore.dev>
In-Reply-To: <544604.patch.5b5da0808462@nixpkgs.nixlore.dev>
References: <544604@nixpkgs.nixlore.dev> <544604.patch.5b5da0808462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544604#discussion_r4018772823
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hindsight-api/default.nix b/pkgs/development/python-modules/hindsight-api/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  };
> +  sourceRoot = "${finalAttrs.src.name}/hindsight-api";
> +
> +  build-system = [ setuptools ];
> +
> +  # Slim is wired in without the [all] extras (not packaged); rewrite the
> +  # requirement to drop the extras marker and the ==0.8.4 pin
> +  # (pythonRelaxDeps can't strip [all], hence substituteInPlace).

```suggestion
```
