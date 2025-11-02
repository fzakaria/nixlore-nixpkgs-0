From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/github-script/merge: various improvements
Date: Sun, 02 Nov 2025 17:34:06 +0000
Message-ID: <457652.rc2484922292@nixpkgs.nixlore.dev>
In-Reply-To: <457652.rc2484751355@nixpkgs.nixlore.dev>
References: <457652@nixpkgs.nixlore.dev> <457652.rc2484751355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457652#discussion_r2484922292
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/README.md b/ci/README.md
> @@ -43,7 +43,7 @@ These issues effectively list PRs the merge bot has interacted with.
>  To ensure security and a focused utility, the bot adheres to specific limitations:
>  
>  - The PR targets `master`, `staging`, or `staging-next`.
> -- The PR only touches files located under `pkgs/by-name/*`.
> +- The PR only touches packages located under `pkgs/by-name/*`.

Uhm, but "all files are inside `pkgs/by-name`" is not correct. When you edit `pkgs/by-name/README.md`, this would be included in your definition (the one with files), but *not* when I say "packages", because the README is not a package.
