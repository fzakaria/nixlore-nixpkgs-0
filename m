From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/README: document nixpkgs-merge-bot
Date: Sat, 01 Nov 2025 22:54:50 +0000
Message-ID: <457657.rc2483985715@nixpkgs.nixlore.dev>
In-Reply-To: <457657.patch.830653ddac09@nixpkgs.nixlore.dev>
References: <457657@nixpkgs.nixlore.dev> <457657.patch.830653ddac09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457657#discussion_r2483985715
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/README.md b/ci/README.md
> @@ -18,6 +18,40 @@ The goal is to eventually have all GitHub specific code in `ci/github-script` an
> [...]
> +```gfm
> +@NixOS/nixpkgs-merge-bot merge
> +```
> +
> +The next time the bot runs it will verify the below constraints, then (if satisfied) merge the PR.
> +
> +The merge bot will reference #306934 on PRs it merges successfully, while unsuccessful attempts will reference #305350.
> +These issues effectively list PRs the merge bot has interacted with.

There's also the rare case of #371492 for failed merges, where "failed" is because of some errors, not because of not satisfying the checklist.
