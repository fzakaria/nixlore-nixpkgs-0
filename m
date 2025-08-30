From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CONTRIBUTING: review and merge conventions
Date: Sat, 30 Aug 2025 18:29:16 +0000
Message-ID: <438686.rc2312050067@nixpkgs.nixlore.dev>
In-Reply-To: <438686.patch.0ba05751f984@nixpkgs.nixlore.dev>
References: <438686@nixpkgs.nixlore.dev> <438686.patch.0ba05751f984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438686#discussion_r2312050067
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -526,7 +526,11 @@ While this potentially can be understood by reading code, PR discussion or upstr
> [...]
>  Package upgrades with more extensive changes require more verbose commit messages.
>  
> -## Merge conventions
> +## Review and Merge conventions
> +
> +Comments on Pull Requests are considered non-blocking by default.
> +Every blocking comment must be explicitly marked as such by using GitHub's "Request Changes" review type.
> +All suggestions for change, blocking or not, should be responded to before merge.

This makes sense for a "blocking review", but it doesn't give any guidance to reviewers who want to post many comments/threads, some of which are blocking or semi-blocking, while others are discussion, nits, tips, etc.

Personally, I try to clarify either in the review summary (_"below are non-blocking suggestions and discussion"_) or in each individual comment thread (_"non-blocking nit:"_, _"you don't need to do this, but"_, etc).


---

> All suggestions for change, blocking or not, should be responded to before merge.

I'm not sure requiring authors to directly comment on all individual threads is necessary; I'm not sure that was the intended meaning, but it is a valid interpretation of this wording.

Sometimes it is obvious from the diff and the "resolved" status that the feedback is addressed, other times it is obvious that the note doesn't need to be addressed in this PR; especially if it says _"not in scope for this PR, but"_.
