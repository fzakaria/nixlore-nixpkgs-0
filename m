From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CONTRIBUTING: review and merge conventions
Date: Sat, 30 Aug 2025 18:54:22 +0000
Message-ID: <438686.rc2312059784@nixpkgs.nixlore.dev>
In-Reply-To: <438686.rc2312050067@nixpkgs.nixlore.dev>
References: <438686@nixpkgs.nixlore.dev> <438686.rc2312050067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438686#discussion_r2312059784
X-GitHub-Login: wolfgangwalther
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

> This makes sense for a "blocking review", but it doesn't give any guidance to reviewers who want to post many comments/threads, some of which are blocking or semi-blocking, while others are discussion, nits, tips, etc.
> 
> Personally, I try to clarify either in the review summary (_"below are non-blocking suggestions and discussion"_) or in each individual comment thread (_"non-blocking nit:"_, _"you don't need to do this, but"_, etc).

Yeah, I left that one open, because I'm not sure, yet, myself. Another way of doing it would be:
- Put your blocking comments in *one* "requesting changes review".
- Put your non-blocking comments in a separate "comment review".

But that's kinda hard to operate with as a reviewer.

What I mostly do is that I repeat in the review summary, which parts exactly are blocking - but *don't* mention "non-blocking" etc. in the other comments. This follows the basic idea "non-blocking by default". Also, the review comment itself is the only one that actually has the red blocking icon. The threads don't really.
