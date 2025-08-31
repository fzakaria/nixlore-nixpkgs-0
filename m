From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CONTRIBUTING: review and merge conventions
Date: Sun, 31 Aug 2025 14:53:14 +0000
Message-ID: <438686.rc2312501460@nixpkgs.nixlore.dev>
In-Reply-To: <438686.patch.0ba05751f984@nixpkgs.nixlore.dev>
References: <438686@nixpkgs.nixlore.dev> <438686.patch.0ba05751f984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438686#discussion_r2312501460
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

This set of recommendations entail more work for the committer than simply squash merging.
They are also ambiguous: Should I always first ask the author to make the changes themselves, or should just go ahead and push the fix myself?

If it is the former: am I then expected to come back to the PR after a timeout and then push the changes myself and merge? That requires me to essentially put every PR i review into my calendar.

After force-pushing a trivial fixup, like rewording a commit message:  am I expected to wait 6+ hours for the linux ofborg builds before merging? The push essentially wipes the old green checkmarks which means I can't prove I did due diligence.
