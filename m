From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/eval: allow local comparison with rebuilds
Date: Thu, 28 Aug 2025 15:51:01 +0000
Message-ID: <437934.rc2307848720@nixpkgs.nixlore.dev>
In-Reply-To: <437934.rc2307820641@nixpkgs.nixlore.dev>
References: <437934@nixpkgs.nixlore.dev> <437934.rc2307820641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437934#discussion_r2307848720
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/README.md b/ci/eval/README.md
> @@ -2,25 +2,46 @@
> [...]
> +```
> +BASELINE=$(nix-build ci -A eval.all --no-out-link)
> +```
> +
> +Then, on the commit with your changes:
> +
> +```
> +nix-build ci -A eval.full --arg baseline $BASELINE

I know. But `compare` is already used!
