From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CONTRIBUTING: review and merge conventions
Date: Sat, 30 Aug 2025 18:43:59 +0000
Message-ID: <438686.rc2312055402@nixpkgs.nixlore.dev>
In-Reply-To: <438686.rc2312047011@nixpkgs.nixlore.dev>
References: <438686@nixpkgs.nixlore.dev> <438686.rc2312047011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438686#discussion_r2312055402
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -526,8 +526,13 @@ While this potentially can be understood by reading code, PR discussion or upstr
> [...]
>  Package upgrades with more extensive changes require more verbose commit messages.
>  
> -Pull requests should not be squash-merged, as this discards information including detail from commit messages, GPG signatures, and authorship.
> +## Merge conventions
> +
> +Pull requests should not be squash-merged, as this discards information including detail from commit messages and authorship.
>  Many pull requests don't make sense as a single commit anyway.
> +To make changes on commit structure and commit messages or apply simple suggestions, committers are encouraged to [push directly to the contributor's branch](https://cli.github.com/manual/gh_pr_checkout) before merging.

> although I see where you're going with it: in order to push changes, it follows that you must first checkout the PR and point git's `FETCH_HEAD` at the PR branch.

Yeah, that part was always the big mystery to me. Once I know how to checkout a contributors PR, I can easily push with what I know already.
