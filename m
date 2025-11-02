From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/github-script/merge: various improvements
Date: Sun, 02 Nov 2025 15:32:29 +0000
Message-ID: <457652.rc2484869691@nixpkgs.nixlore.dev>
In-Reply-To: <457652.rc2484751355@nixpkgs.nixlore.dev>
References: <457652@nixpkgs.nixlore.dev> <457652.rc2484751355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457652#discussion_r2484869691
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

No, these non-package files can't be modified with the merge-bot. That's why I changed it to *packages*, not files.
