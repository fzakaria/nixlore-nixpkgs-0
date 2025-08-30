From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CONTRIBUTING: review and merge conventions
Date: Sat, 30 Aug 2025 18:57:44 +0000
Message-ID: <438686.rc2312061891@nixpkgs.nixlore.dev>
In-Reply-To: <438686.rc2312052678@nixpkgs.nixlore.dev>
References: <438686@nixpkgs.nixlore.dev> <438686.rc2312052678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438686#discussion_r2312061891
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

> > Grey "comments" also appear friendlier and less confrontational for inexperienced contributors. It seems more likely that authors will engage with friendly feedback as opposed to blunt requests for changes. Or at least, it'll be a more enjoyable experience for all involved.
> 
> Tbh, I don't think I agree with that - not even from the perspective of a contributor, even the first-time. A red blocking review indicates clearly that something needs to change... and then when red is gone, that's a great feeling.
> 
> CI is red, too, and everybody should be used to that.

This is logical. Although, logic doesn't always apply to emotions 😉 

That said, I think your earlier comment addresses the main concern and my "red can be confrontational" concern was only meant as a possible viewpoint, not something that necessarily needed to be addressed.

I agree, it being the intended mechanism should trump all else.
