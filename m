From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CONTRIBUTING: review and merge conventions
Date: Sat, 30 Aug 2025 18:22:03 +0000
Message-ID: <438686.rc2312047962@nixpkgs.nixlore.dev>
In-Reply-To: <438686.patch.0ba05751f984@nixpkgs.nixlore.dev>
References: <438686@nixpkgs.nixlore.dev> <438686.patch.0ba05751f984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438686#discussion_r2312047962
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -526,8 +526,13 @@ While this potentially can be understood by reading code, PR discussion or upstr
> [...]
> -Pull requests should not be squash-merged, as this discards information including detail from commit messages, GPG signatures, and authorship.
> +## Merge conventions
> +
> +Pull requests should not be squash-merged, as this discards information including detail from commit messages and authorship.
>  Many pull requests don't make sense as a single commit anyway.
> +To make changes on commit structure and commit messages or apply simple suggestions, committers are encouraged to [push directly to the contributor's branch](https://cli.github.com/manual/gh_pr_checkout) before merging.
> +Contributors should be given reasonable time to resolve those issues themselves before doing so.
> +If a contributor does not want committers to push to their branch, they have to uncheck the "Allow edits and access to secrets by maintainers" box explicitly.

nit: "they have to" feels like awkward wording. Perhaps it should be "they should", "they can", or "they must"?
