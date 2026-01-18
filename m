From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgt-calc: 1.13.0 -> 1.14.0
Date: Sun, 18 Jan 2026 22:37:15 +0000
Message-ID: <481386.rc2702781503@nixpkgs.nixlore.dev>
In-Reply-To: <481386.patch.57671d17f212@nixpkgs.nixlore.dev>
References: <481386@nixpkgs.nixlore.dev> <481386.patch.57671d17f212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481386#discussion_r2702781503
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cg/cgt-calc/package.nix b/pkgs/by-name/cg/cgt-calc/package.nix
> @@ -1,22 +1,38 @@
> [...]
> -    repo = "capital-gains-calculator";
> -    rev = "v${version}";
> -    hash = "sha256-y/Y05wG89nccXyxfjqazyPJhd8dOkfwRJre+Rzx97Hw=";
> +  src = applyPatches {
> +    src = fetchFromGitHub {
> +      owner = "KapJI";
> +      repo = "capital-gains-calculator";
> +      rev = "v${version}";

Just realized that I forgot to update my Python _applications_ to use the `finalAttrs` idiom. 

Leaving this as a TODO for myself, no need to act on it.
