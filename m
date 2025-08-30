From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CONTRIBUTING: review and merge conventions
Date: Sat, 30 Aug 2025 21:13:59 +0000
Message-ID: <438686.rc2312110463@nixpkgs.nixlore.dev>
In-Reply-To: <438686.rc2312052678@nixpkgs.nixlore.dev>
References: <438686@nixpkgs.nixlore.dev> <438686.rc2312052678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438686#discussion_r2312110463
X-GitHub-Login: tomberek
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

This provides a great way for the reviewer to signal that their review is either just a comment or an actual blocker. We need to consider the difference in responsibility this places on the reviewer; a blocking review should imply that the reviewer will return to resolve or engage with responses, etc. On the other hand, a non-blocking comment or recommendation doesn’t imply a responsibility to come back (are at least it is smaller expectation).

Also agree with having a comment that an "abandoned blocking review" can be dismissed - definining abandoned is a very fuzzy and I'm not sure what is the best way to explain what a reasonable amount of time is.

Overall, thank you. This is a good change. These are social conventions that will help people communicate and understand each other's expectations.
