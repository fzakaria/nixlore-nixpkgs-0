From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CONTRIBUTING: review and merge conventions
Date: Sun, 31 Aug 2025 15:48:38 +0000
Message-ID: <438686.rc2312521356@nixpkgs.nixlore.dev>
In-Reply-To: <438686.rc2312501460@nixpkgs.nixlore.dev>
References: <438686@nixpkgs.nixlore.dev> <438686.rc2312501460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438686#discussion_r2312521356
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

> I would also often squash merge without bothering the PR author, if it's for something trivial like a misformatted commit message. It takes me seconds to fix, when merging but would waste minutes of their time. I'd still probably do this even if the convenient button wasn't there, when it just didn't seem worth the trouble of the round trip for something unobjectionable.

So the criterium for both of you doesn't seem to be "I gave them a review and they didn't react for X", but rather "they have not been active on the PR for X", do I understand correctly?

Maybe that could work, to rephrase it so something like this should only be done when there as been no activity for a certain period of time. This can mean both that they didn't react to a previous comment - or that for these smaller changes a new round trip doesn't make sense.
