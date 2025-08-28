From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/eval: allow local comparison with rebuilds
Date: Thu, 28 Aug 2025 15:52:56 +0000
Message-ID: <437934.rc2307853137@nixpkgs.nixlore.dev>
In-Reply-To: <437934.rc2307758647@nixpkgs.nixlore.dev>
References: <437934@nixpkgs.nixlore.dev> <437934.rc2307758647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437934#discussion_r2307853137
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/README.md b/ci/eval/README.md
> @@ -2,25 +2,46 @@
> [...]
> +  nix-build ci -A eval.singleSystem
> +  ```
> +
> +- Run eval for all supported systems:
> +  ```
> +  nix-build ci -A eval.all \
> +    --max-jobs 4 \
> +    --cores 2

Let's just cut it from this example and have the commentary below direct people with problems that they might want to look into `--cores` and `--jobs`.
