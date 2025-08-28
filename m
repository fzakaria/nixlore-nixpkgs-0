From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buck2: Refactor to be dynamic, clean-up
Date: Thu, 28 Aug 2025 19:27:35 +0000
Message-ID: <437985.rc2308341908@nixpkgs.nixlore.dev>
In-Reply-To: <437985.patch.a9022a9cd608@nixpkgs.nixlore.dev>
References: <437985@nixpkgs.nixlore.dev> <437985.patch.a9022a9cd608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437985#discussion_r2308341908
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buck2/hashes.json b/pkgs/by-name/bu/buck2/hashes.json
> @@ -1,11 +1,21 @@
> [...]
> +  },
> +  "aarch64-darwin": {
> +    "buck2": "sha256-XtGs7g64s76AYhpFDbqSuSlblRauxJM0PaAk1MNNgxA=",
> +    "rust-project": "sha256-CkyLLv41iJTKHVB0e355ZO2MV7NzQeiF1gtWEGF5oAY="
> +  },
> +  "version": "2025-08-15",
> +  "preludeGit": "892cb85f5fc3258c7e4f89a836821ec4b8c7ee44",
> +  "preludeFod": "892cb85f5fc3258c7e4f89a836821ec4b8c7ee44"

this hash is definitely wrong because a git commit is not admissible as a hash to nix.
