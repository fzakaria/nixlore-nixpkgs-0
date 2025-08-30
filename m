From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CONTRIBUTING: review and merge conventions
Date: Sat, 30 Aug 2025 18:36:34 +0000
Message-ID: <438686.rc2312052678@nixpkgs.nixlore.dev>
In-Reply-To: <438686.patch.0ba05751f984@nixpkgs.nixlore.dev>
References: <438686@nixpkgs.nixlore.dev> <438686.patch.0ba05751f984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438686#discussion_r2312052678
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -526,8 +526,17 @@ While this potentially can be understood by reading code, PR discussion or upstr
>  Simple package version updates need to include the attribute name, old and new versions, as well as a reference to the release notes or changelog.
>  Package upgrades with more extensive changes require more verbose commit messages.
>  
> -Pull requests should not be squash-merged, as this discards information including detail from commit messages, GPG signatures, and authorship.
> +## Review and Merge conventions
> +
> +Comments on Pull Requests are considered non-blocking by default.
> +Every blocking comment must be explicitly marked as such by using GitHub's "Request Changes" review type.

I'm not sure how I feel about this guidance.

One problem with "Request Changes" reviews is if you aren't available to re-review when the PR is ready for merge, it means someone else has to be comfortable dismissing your initial review.

A "comment" review, that makes clear by its wording which things need to change and which things aren't important, on the other hand, is less intimidating to ignore if the original reviewer isn't coming back and the subsequent reviewer can see the original suggestions have been applied.

---

Grey "comments" also appear friendlier and less confrontational for inexperienced contributors. It seems more likely that authors will engage with friendly feedback as opposed to blunt requests for changes. Or at least, it'll be a more enjoyable experience for all involved.

I don't know how important this is, though. Red "request changes" reviews _are_ GitHub's intended method of blocking a PR via a review.
