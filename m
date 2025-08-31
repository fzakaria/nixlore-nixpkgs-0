From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CONTRIBUTING: review and merge conventions
Date: Sun, 31 Aug 2025 15:38:44 +0000
Message-ID: <438686.rc2312518132@nixpkgs.nixlore.dev>
In-Reply-To: <438686.rc2312501460@nixpkgs.nixlore.dev>
References: <438686@nixpkgs.nixlore.dev> <438686.rc2312501460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438686#discussion_r2312518132
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -526,8 +526,14 @@ While this potentially can be understood by reading code, PR discussion or upstr
> [...]
>  
> -Pull requests should not be squash-merged, as this discards information including detail from commit messages, GPG signatures, and authorship.
> -Many pull requests don't make sense as a single commit anyway.
> +## Merge conventions
> +
> +To make changes on commit structure and commit messages or apply simple suggestions, committers are encouraged to [checkout the PR](https://cli.github.com/manual/gh_pr_checkout) and push directly to the contributor's branch before merging.
> +Contributors should be given reasonable time to resolve those issues themselves before doing so.
> +If a contributor does not want committers to push to their branch, they must uncheck the "Allow edits and access to secrets by maintainers" box explicitly.

> Squash merging will not be possible anymore when the Merge Queue is enabled. What alternative do you propose?

Is this a github limitation or a restriction we're opting in to? If the latter I would reconsider.

> Not sure what's ambiguous about that - ofc you would comment on these first. You currently would not squash merge while in the author is still responsive, right? In that case it makes much more sense to tell them what to do, so they can learn and not just do it for them.

This rigid approach will increase the number of review cycles and unmerged PRs. 
In my experience, most drive-by PRs 3 weeks old or more usually do not get updated by the author.
As such I prefer squash merging these + leaving a comment about what to be mindful of next time so they can learn. 
I have this as a saved response.

To remove the ambiguity, perhaps:

```suggestion
Contributors should be given reasonable time to make changes on commit structure and commit messages or apply simple suggestions.
If the contributor is unresposive, we encourage committers to [checkout the PR](https://cli.github.com/manual/gh_pr_checkout) and push directly to the contributor's branch before merging.
If a contributor does not want committers to push to their branch, they must uncheck the "Allow edits and access to secrets by maintainers" box explicitly.
```

> You can enable auto-merge after pushing. [...]

In other words: no I would not be expected to wait for ofborg. :+1:
Linking to the old CI results is a good idea!
Both of these things should be documented.
