From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CONTRIBUTING: review and merge conventions
Date: Sat, 30 Aug 2025 19:42:55 +0000
Message-ID: <438686.rc2312078817@nixpkgs.nixlore.dev>
In-Reply-To: <438686.rc2312047011@nixpkgs.nixlore.dev>
References: <438686@nixpkgs.nixlore.dev> <438686.rc2312047011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438686#discussion_r2312078817
X-GitHub-Login: MattSturgeon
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

I don't want the text to get too verbose, but maybe we should phrase it from the perspective of _"you should checkout the PR and then push your changes directly to the author's branch"_?
