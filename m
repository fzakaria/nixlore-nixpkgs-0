From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CONTRIBUTING: review and merge conventions
Date: Sun, 31 Aug 2025 15:44:55 +0000
Message-ID: <438686.rc2312520235@nixpkgs.nixlore.dev>
In-Reply-To: <438686.rc2312501460@nixpkgs.nixlore.dev>
References: <438686@nixpkgs.nixlore.dev> <438686.rc2312501460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438686#discussion_r2312520235
X-GitHub-Login: wolfgangwalther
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

> This rigid approach will increase the number of review cycles and unmerged PRs.
> In my experience, most drive-by PRs 3 weeks old or more usually do not get updated by the author.
> As such I prefer squash merging these + leaving a comment about what to be mindful of next time so they can learn.
> I have this as a saved response.

Would you propose a less rigid approach instead? Aka something where you don't need to wait? I can see that working with squash merge, but I expect this to be too controversial with pushes to the contributors branch.
